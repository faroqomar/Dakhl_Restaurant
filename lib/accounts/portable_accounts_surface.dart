import 'dart:async';

import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';

import '../l10n/l10n.dart';
import '../ui/components.dart';
import '../ui/dialogs.dart';
import '../ui/theme.dart';
import 'portable_account_transfer_controller.dart';

/// Localized description of transfer capability failure codes.
String portableTransferErrorMessage(String code, [AppLocalizations? l10n]) {
  final t = l10n ?? l10nForCode('ar');
  return switch (code) {
    'unsupported_version' ||
    'unsupported_format' => t.portableErrUnsupportedVersion,
    'invalid_payload' || 'invalid_workspace' => t.portableErrInvalidPayload,
    'payload_too_large' || 'input_too_large' => t.portableErrTooLarge,
    'stale_revision' || 'conflict' => t.portableErrConflict,
    'commit_unknown' => t.portableErrCommitUnknown,
    'no_previous_copy' => t.portableErrNoPrevious,
    'no_pending_import' => t.portableErrNoPending,
    'file_unreadable' ||
    'file_unavailable' ||
    'native_open_failed' => t.portableErrFileUnreadable,
    'cancelled' => t.portableErrCancelled,
    'busy' => t.portableErrBusy,
    'disposed' => t.portableErrDisposed,
    'corrupt_state' || 'unsupported_fields' => t.portableErrCorrupt,
    'unsaved_import' => t.portableErrUnsavedImport,
    'account_missing' => t.portableErrMissing,
    _ => t.portableErrGeneric(code),
  };
}

/// Portable accounts data and backup surface conforming to the approved C7
/// `phone-settings-data` frame and shared Phase 02 patterns (A-status, B-file-errors,
/// C-recovery, E-narrow-recovery, F-large-text).
///
/// It provides concrete import/export/settings data UI over [PortableAccountTransferController]
/// and [FileTransferCapability]. When a replacement import is confirmed and committed,
/// it notifies via [onImportApplied] so that the parent composition owner can reopen
/// the session after generation replacement.
class PortableAccountsSurface extends StatefulWidget {
  const PortableAccountsSurface({
    super.key,
    required this.controller,
    this.transfer,
    this.onImportApplied,
  });

  final PortableAccountTransferController controller;
  final FileTransferCapability? transfer;
  final ValueChanged<DocumentSnapshot>? onImportApplied;

  @override
  State<PortableAccountsSurface> createState() =>
      _PortableAccountsSurfaceState();
}

class _PortableAccountsSurfaceState extends State<PortableAccountsSurface> {
  String? _statusMessage;
  DakhlStatusKind _statusKind = DakhlStatusKind.info;
  bool _lastExportFailed = false;

  AppLocalizations get _t => l10nOf(context);
  String _err(String code) => portableTransferErrorMessage(code, _t);

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(PortableAccountsSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onControllerChanged);
      widget.controller.addListener(_onControllerChanged);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChanged);
    super.dispose();
  }

  void _onControllerChanged() {
    if (mounted) setState(() {});
  }

  bool get _isInteractionBlocked =>
      widget.controller.busy ||
      widget.controller.isWriteBlocked() ||
      widget.controller.needsReadback;

  Future<void> _export({bool retry = false}) async {
    final transfer = widget.transfer;
    if (transfer == null || _isInteractionBlocked) return;

    setState(() {
      _lastExportFailed = false;
      _statusMessage = null;
    });

    final result = await widget.controller.exportTo(transfer, retry: retry);
    if (!mounted) return;

    setState(() {
      if (result is CapabilitySuccess<void>) {
        _lastExportFailed = false;
        _statusMessage = _t.portableBackupExportSuccess;
        _statusKind = DakhlStatusKind.saved;
      } else if (result is CapabilityFailure<void>) {
        _lastExportFailed = true;
        _statusMessage = _t.portableBackupExportFailed(_err(result.code));
        _statusKind = DakhlStatusKind.error;
      }
    });
  }

  Future<void> _pickImport() async {
    final transfer = widget.transfer;
    if (transfer == null || _isInteractionBlocked) return;

    setState(() {
      _statusMessage = null;
    });

    final outcome = await widget.controller.pickImport(transfer);
    if (!mounted) return;

    setState(() {
      if (outcome is CapabilityCancelled) {
        // User cancelled picker gracefully; retain state.
        return;
      }
      if (outcome case CapabilityFailure(:final code)) {
        _statusMessage = _t.portableBackupImportFailed(_err(code));
        _statusKind = DakhlStatusKind.error;
        return;
      }
      if (outcome is CapabilitySuccess<PendingPortableAccountImport>) {
        _statusMessage = _t.portableImportReady;
        _statusKind = DakhlStatusKind.info;
      }
    });
  }

  Future<void> _preparePrevious() async {
    if (_isInteractionBlocked || widget.controller.hasPendingImport) return;
    final result = await widget.controller.preparePrevious();
    if (!mounted) return;
    setState(() {
      _statusKind = result is CapabilitySuccess
          ? DakhlStatusKind.info
          : DakhlStatusKind.error;
      _statusMessage = result is CapabilitySuccess
          ? _t.portablePreviousReady
          : _err((result as CapabilityFailure).code);
    });
  }

  void _cancelImport() {
    if (_isInteractionBlocked) return;
    widget.controller.cancelImport();
    setState(() {
      _statusMessage = _t.portableImportCancelled;
      _statusKind = DakhlStatusKind.info;
    });
  }

  Future<void> _confirmImport() async {
    if (!widget.controller.hasPendingImport || _isInteractionBlocked) return;

    final candidate = widget.controller.pendingImport!;
    final restaurantName = candidate
        .state
        .account
        .preferences
        .restaurant['name']
        ?.trim();
    final displayName = (restaurantName != null && restaurantName.isNotEmpty)
        ? restaurantName
        : _t.portableSelectedBackup;

    final accepted = await showDakhlDialog<bool>(
      context: context,
      title: _t.accountsReplaceTitle,
      body: Text(_t.portableConfirmImportBody(displayName)),
      actions: [
        DakhlButton(
          label: _t.actionCancel,
          autofocus: true,
          onPressed: () =>
              Navigator.of(context, rootNavigator: true).pop(false),
        ),
        DakhlButton(
          label: _t.accountsReplaceConfirm,
          kind: DakhlButtonKind.primary,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(true),
        ),
      ],
    );

    if (accepted != true || !mounted) {
      return;
    }

    final result = await widget.controller.confirmImport();
    if (!mounted) return;

    setState(() {
      if (result is CapabilitySuccess<void>) {
        _statusMessage = _t.portableImportSuccess;
        _statusKind = DakhlStatusKind.saved;
        widget.onImportApplied?.call(widget.controller.snapshot);
      } else if (result is CapabilityFailure<void>) {
        _statusMessage = _t.portableImportFailed(_err(result.code));
        _statusKind = DakhlStatusKind.error;
      }
    });
  }

  Future<void> _reconcile() async {
    if (widget.controller.busy || widget.controller.isWriteBlocked()) return;

    final result = await widget.controller.reconcile();
    if (!mounted) return;

    setState(() {
      if (result is CapabilitySuccess<void>) {
        _statusMessage = _t.portableReconcileSuccess;
        _statusKind = DakhlStatusKind.saved;
        widget.onImportApplied?.call(widget.controller.snapshot);
      } else if (result is CapabilityFailure<void>) {
        _statusMessage = _t.portableReconcileFailed(_err(result.code));
        _statusKind = DakhlStatusKind.error;
      }
    });
  }

  Future<void> _reload() async {
    if (widget.controller.busy || widget.controller.isWriteBlocked()) return;

    final before = widget.controller.snapshot;
    final result = await widget.controller.reload(discardPendingImport: true);
    if (!mounted) return;

    setState(() {
      if (result is CapabilitySuccess<void>) {
        _statusMessage = _t.portableReloadSuccess;
        _statusKind = DakhlStatusKind.saved;
        final after = widget.controller.snapshot;
        if (after.fence != before.fence ||
            after.revision != before.revision ||
            after.payload != before.payload ||
            after.writeToken != before.writeToken) {
          widget.onImportApplied?.call(after);
        }
      } else if (result is CapabilityFailure<void>) {
        _statusMessage = _t.portableReloadFailed(_err(result.code));
        _statusKind = DakhlStatusKind.error;
      }
    });
  }

  Widget _buildStatusBanner() {
    final controller = widget.controller;

    if (controller.busy) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: DakhlStatus(
          message: _t.portableBusySaving,
          kind: DakhlStatusKind.saving,
        ),
      );
    }

    if (controller.needsReadback) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: DakhlStatus(
          key: const Key('portable-status-unknown'),
          message: _t.portableUnknownBanner,
          kind: DakhlStatusKind.error,
          onRetry: _reconcile,
        ),
      );
    }

    if (controller.requiresReload) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: DakhlStatus(
          key: const Key('portable-status-reload'),
          message: _t.portableReloadBanner,
          kind: DakhlStatusKind.error,
          onRetry: _reload,
        ),
      );
    }

    if (_statusMessage != null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: DakhlStatus(
          key: const Key('portable-status-message'),
          message: _statusMessage!,
          kind: _statusKind,
          onCancel: () => setState(() => _statusMessage = null),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildCandidateSummary(PendingPortableAccountImport pending) {
    final candidateState = pending.state;
    final restaurantName = candidateState.account.preferences.restaurant['name']
        ?.trim();
    final displayName = (restaurantName != null && restaurantName.isNotEmpty)
        ? restaurantName
        : _t.commonUnnamed;

    return DakhlPanel(
      key: const Key('portable-candidate-summary'),
      borderColor: DakhlTokens.focus,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              Semantics(
                header: true,
                child: Text(
                  pending.isRecovery
                      ? _t.portablePreviousSummaryTitle
                      : _t.portableImportSummaryTitle,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              DakhlBadge(_t.portableCandidateBadge),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _t.portableCandidateDescription,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: DakhlTokens.muted),
          ),
          const SizedBox(height: 14),
          _buildInfoRow(_t.portableInfoRestaurantName, displayName),
          _buildInfoRow(
            _t.portableInfoJournalsCount,
            '${candidateState.journals.length}',
          ),
          _buildInfoRow(
            _t.portableInfoReceiptsCount,
            '${candidateState.receipts.length}',
          ),
          _buildInfoRow(
            _t.portableInfoCutoverDate,
            candidateState.cutoverState.cutoverDate?.toString() ??
                _t.portableNotSet,
          ),
          _buildInfoRow(
            _t.portableInfoFileSize,
            _t.portableByteCount(pending.byteLength),
          ),
          ..._coverageRows(pending),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              DakhlButton(
                key: const Key('portable-confirm-button'),
                label: _t.accountsReplaceConfirm,
                kind: DakhlButtonKind.primary,
                busy: widget.controller.busy,
                onPressed: _isInteractionBlocked ? null : _confirmImport,
              ),
              DakhlButton(
                key: const Key('portable-cancel-button'),
                label: _t.actionCancel,
                onPressed: _isInteractionBlocked ? null : _cancelImport,
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _coverageRows(PendingPortableAccountImport pending) {
    final source = pending.state.account.toJson();
    final t = _t;
    final labels = <String, String>{
      'days': t.portableCoverageDays,
      'categories': t.portableCoverageCategories,
      'products': t.portableCoverageProducts,
      'stockEntries': t.portableCoverageStockEntries,
      'sales': t.portableCoverageSales,
      'saleReturns': t.portableCoverageReturns,
      'suppliers': t.portableCoverageSuppliers,
      'materials': t.portableCoverageMaterials,
      'invoices': t.portableCoverageInvoices,
      'payments': t.portableCoveragePayments,
      'debts': t.portableCoverageDebts,
      'transactions': t.portableCoverageTransactions,
      'transfers': t.portableCoverageTransfers,
      'workers': t.portableCoverageWorkers,
      'savingsEntries': t.portableCoverageSavings,
    };
    return [
      _buildInfoRow(t.portableSchemaVersionLabel, '12'),
      for (final entry in labels.entries)
        _buildInfoRow(entry.value, switch (source[entry.key]) {
          List values => '${values.length}',
          Map values => '${values.length}',
          _ => '0',
        }),
    ];
  }

  Widget _buildInfoRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 360) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: DakhlTokens.muted),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 140,
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: DakhlTokens.muted),
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    ),
  );

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final currentRestaurant = controller.account.preferences.restaurant['name']
        ?.trim();
    final displayName =
        (currentRestaurant != null && currentRestaurant.isNotEmpty)
        ? currentRestaurant
        : _t.commonUnnamed;

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: EdgeInsets.all(DakhlTokens.gutter(constraints.maxWidth)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header matching C7 phone-settings-data
            Semantics(
              header: true,
              child: Text(
                _t.portableHeaderTitle,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _t.portableHeaderSubtitle,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: DakhlTokens.muted),
            ),
            const SizedBox(height: 20),

            _buildStatusBanner(),

            // Panel 1: Current Backup & Authority Status
            DakhlPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          _t.portableBackupStatusTitle,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DakhlBadge(_t.statusAccountsSaved),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _t.portableBackupStatusDesc,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: DakhlTokens.muted),
                  ),
                  const SizedBox(height: 14),
                  _buildInfoRow(_t.portableCurrentRestaurantLabel, displayName),
                  _buildInfoRow(
                    _t.portableJournalsLabel,
                    _t.portableJournalEntryCount(controller.journals.length),
                  ),
                  _buildInfoRow(
                    _t.portableReceiptsLabel,
                    _t.portableReceiptCount(controller.receipts.length),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      DakhlButton(
                        key: const Key('portable-previous-button'),
                        label: _t.portablePreviewPreviousButton,
                        onPressed:
                            (_isInteractionBlocked ||
                                controller.hasPendingImport)
                            ? null
                            : _preparePrevious,
                      ),
                      DakhlButton(
                        key: const Key('portable-reload-button'),
                        label: _t.portableRefreshButton,
                        busy: controller.busy,
                        onPressed: _isInteractionBlocked ? null : _reload,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Panel 2: Candidate Import Summary (if pending)
            if (controller.hasPendingImport) ...[
              _buildCandidateSummary(controller.pendingImport!),
              const SizedBox(height: 18),
            ],

            // Panel 3: Export Section
            DakhlPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      _t.portableExportSectionTitle,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _t.portableExportSectionDesc,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: DakhlTokens.muted),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      DakhlButton(
                        key: const Key('portable-export-button'),
                        label: _t.portableExportButton,
                        kind: DakhlButtonKind.primary,
                        busy: controller.busy,
                        onPressed:
                            (_isInteractionBlocked || widget.transfer == null)
                            ? null
                            : () => _export(retry: false),
                      ),
                      if (_lastExportFailed ||
                          controller.hasRetainedExportBytes)
                        DakhlButton(
                          key: const Key('portable-export-retry-button'),
                          label: _t.portableExportRetryButton,
                          kind: DakhlButtonKind.primary,
                          busy: controller.busy,
                          onPressed:
                              (_isInteractionBlocked || widget.transfer == null)
                              ? null
                              : () => _export(retry: true),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Panel 4: Import Section
            DakhlPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      _t.portableImportSectionTitle,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _t.portableImportSectionDesc,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: DakhlTokens.muted),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      DakhlButton(
                        key: const Key('portable-import-button'),
                        label: _t.portableImportButton,
                        busy: controller.busy,
                        onPressed:
                            (_isInteractionBlocked || widget.transfer == null)
                            ? null
                            : _pickImport,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
