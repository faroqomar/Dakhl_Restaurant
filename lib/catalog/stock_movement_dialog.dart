import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';
import 'package:madar_domain/madar_domain.dart';

import '../l10n/l10n.dart';

import '../accounts/account_document.dart';
import '../inventory/inventory_commands.dart';
import '../shell/shell_view_model.dart';
import '../ui/components.dart';
import '../ui/dialogs.dart';
import '../ui/theme.dart';
import 'catalog_formatters.dart';
import 'catalog_read_model.dart';
import 'catalog_view_model.dart';

enum MovementFormKind {
  restock(StockEntryKind.restock),
  adjustment(StockEntryKind.adjustment),
  loss(StockEntryKind.adjustment);

  const MovementFormKind(this.entryKind);
  final StockEntryKind entryKind;

  String label(AppLocalizations l10n) => switch (this) {
    MovementFormKind.restock => l10n.stockKindRestock,
    MovementFormKind.adjustment => l10n.stockKindAdjustment,
    MovementFormKind.loss => l10n.stockKindLoss,
  };
}

Future<bool?> showStockMovementDialog(
  BuildContext context, {
  required CatalogViewModel viewModel,
  required CatalogProduct product,
  ShellViewModel? shell,
  DateOnly? today,
}) {
  final formKey = GlobalKey<_StockMovementDialogState>();
  return showDakhlDialog<bool>(
    context: context,
    title: l10nOf(context).stockMovementTitle,
    subtitle: l10nOf(context).stockMovementSubtitle(
      product.name,
      CatalogFormatters.formatQuantity(product.availableUnits),
      CatalogFormatters.displayUnit(product.unit, l10nOf(context)),
    ),
    wide: false,
    canDismiss: () async =>
        await formKey.currentState?._confirmDismiss() ?? false,
    body: StockMovementDialog(
      key: formKey,
      viewModel: viewModel,
      product: product,
      shell: shell,
      today: today ?? CatalogFormatters.today(),
    ),
    actions: const [],
  );
}

class StockMovementDialog extends StatefulWidget {
  const StockMovementDialog({
    super.key,
    required this.viewModel,
    required this.product,
    this.shell,
    required this.today,
  });

  final CatalogViewModel viewModel;
  final CatalogProduct product;
  final ShellViewModel? shell;
  final DateOnly today;

  @override
  State<StockMovementDialog> createState() => _StockMovementDialogState();
}

class _StockMovementDialogState extends State<StockMovementDialog> {
  MovementFormKind _kind = MovementFormKind.restock;
  late final TextEditingController _quantityController;
  late final TextEditingController _dateController;
  late final TextEditingController _notesController;

  late final CatalogEditSession? _session;
  bool _busy = false;
  bool _dirty = false;
  String? _formError;

  @override
  void initState() {
    super.initState();
    try {
      _session = widget.viewModel.beginEdit();
    } catch (_) {
      _session = null;
    }
    _quantityController = TextEditingController();
    _dateController = TextEditingController(text: widget.today.toString());
    _notesController = TextEditingController();
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _dateController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _markDirty() {
    if (!_dirty) {
      _dirty = true;
      widget.shell?.markFormDirty(true);
    }
    if (_formError != null) {
      setState(() => _formError = null);
    }
  }

  Future<bool> _confirmDismiss() async {
    if (_busy) return false;
    if (!_dirty) return true;
    final discard = await showDakhlDiscardDialog(context);
    if (discard) {
      widget.shell?.markFormDirty(false);
    }
    return discard;
  }

  Future<void> _handleSave() async {
    if (_busy || widget.viewModel.busy) return;
    if (_session == null) {
      setState(
        () => _formError = CatalogFormatters.errorMessage(
          'stale_revision',
          l10nOf(context),
        ),
      );
      return;
    }
    final qtyText = _quantityController.text.trim();
    if (qtyText.isEmpty) {
      setState(() => _formError = l10nOf(context).stockMovementQtyPrompt);
      return;
    }

    BigInt parsedUnits;
    try {
      if (_kind == MovementFormKind.adjustment) {
        parsedUnits = CatalogFormatters.parseQuantity(qtyText, signed: true);
        if (parsedUnits == BigInt.zero) {
          setState(
            () => _formError = CatalogFormatters.errorMessage(
              'zero_quantity',
              l10nOf(context),
            ),
          );
          return;
        }
      } else {
        parsedUnits = CatalogFormatters.parseQuantity(qtyText, positive: true);
        if (parsedUnits <= BigInt.zero) {
          setState(
            () => _formError = CatalogFormatters.errorMessage(
              'invalid_sign',
              l10nOf(context),
            ),
          );
          return;
        }
      }
    } on Object {
      setState(
        () => _formError = CatalogFormatters.errorMessage(
          'invalid_stock_quantity',
          l10nOf(context),
        ),
      );
      return;
    }

    DateOnly effectiveDate;
    try {
      effectiveDate = CatalogFormatters.parseDate(_dateController.text);
    } on Object {
      setState(() => _formError = l10nOf(context).stockMovementInvalidDate);
      return;
    }

    final notes = _notesController.text.trim();
    if ((_kind == MovementFormKind.adjustment ||
            _kind == MovementFormKind.loss) &&
        notes.isEmpty) {
      setState(() => _formError = l10nOf(context).stockMovementReasonRequired);
      return;
    }

    // Determine exact movement delta units based on kind
    final BigInt finalDeltaUnits = switch (_kind) {
      MovementFormKind.restock => parsedUnits,
      MovementFormKind.adjustment => parsedUnits,
      MovementFormKind.loss => -parsedUnits,
    };

    // The Arabic loss prefix is persisted record data (legacy-compatible
    // marker), so it stays Arabic regardless of the UI language.
    final finalNote =
        _kind == MovementFormKind.loss && !notes.startsWith('تالف')
        ? 'تالف: $notes'
        : notes;

    final movement = InventoryMovement(
      id: CatalogFormatters.generateId('m'),
      productId: widget.product.id,
      quantityUnits: finalDeltaUnits,
      effectiveDate: effectiveDate,
      kind: _kind.entryKind,
      createdAt: CatalogFormatters.currentIsoTimestamp(),
      note: finalNote,
    );

    setState(() {
      _busy = true;
      _formError = null;
    });

    final result = await widget.viewModel.postMovement(
      movement,
      session: _session,
    );
    if (!mounted) return;

    setState(() => _busy = false);

    switch (result) {
      case CapabilitySuccess<AccountDocument>(:final value):
        if (!identical(widget.viewModel.repository.document, value)) {
          setState(
            () => _formError = CatalogFormatters.errorMessage(
              'stale_revision',
              l10nOf(context),
            ),
          );
          return;
        }
        widget.shell?.markFormDirty(false);
        if (mounted) Navigator.of(context).pop(true);
      case CapabilityFailure(:final code):
        if (mounted) {
          setState(
            () => _formError = CatalogFormatters.errorMessage(
              code,
              l10nOf(context),
            ),
          );
        }
      case CapabilityCancelled():
        if (mounted) {
          setState(() => _formError = l10nOf(context).productErrCancelled);
        }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope<void>(
    canPop: true,
    child: LayoutBuilder(
      builder: (context, constraints) {
        final stacked = DakhlTokens.stacked(context, constraints.maxWidth);

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_formError != null) ...[
                DakhlStatus(
                  message: _formError!,
                  kind: DakhlStatusKind.error,
                  onRetry: _handleSave,
                ),
                const SizedBox(height: 14),
              ],

              // Movement Kind Dropdown
              DakhlSelect<MovementFormKind>(
                label: l10nOf(context).stockMovementTypeLabel,
                value: _kind,
                items: [
                  for (final k in MovementFormKind.values)
                    DropdownMenuItem(
                      value: k,
                      child: Text(k.label(l10nOf(context))),
                    ),
                ],
                onChanged: _busy
                    ? null
                    : (val) {
                        if (val != null) {
                          setState(() => _kind = val);
                          _markDirty();
                        }
                      },
              ),

              // Quantity & Date
              if (stacked) ...[
                DakhlField(
                  label: _kind == MovementFormKind.adjustment
                      ? l10nOf(context).stockMovementQtyAdjustmentLabel
                      : l10nOf(context).stockMovementQtyUnitLabel(
                          CatalogFormatters.displayUnit(
                            widget.product.unit,
                            l10nOf(context),
                          ),
                        ),
                  controller: _quantityController,
                  kind: DakhlFieldKind.quantity,
                  onChanged: (_) => _markDirty(),
                  enabled: !_busy,
                  autofocus: true,
                  hintText: _kind == MovementFormKind.adjustment
                      ? l10nOf(context).stockMovementQtyAdjustmentHint
                      : '10',
                ),
                DakhlField(
                  label: l10nOf(context).stockHistoryColDate,
                  controller: _dateController,
                  kind: DakhlFieldKind.date,
                  onChanged: (_) => _markDirty(),
                  enabled: !_busy,
                ),
              ] else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: DakhlField(
                        label: _kind == MovementFormKind.adjustment
                            ? l10nOf(context).stockMovementQtyAdjustmentShort
                            : l10nOf(context).stockMovementQtyUnitLabel(
                                CatalogFormatters.displayUnit(
                                  widget.product.unit,
                                  l10nOf(context),
                                ),
                              ),
                        controller: _quantityController,
                        kind: DakhlFieldKind.quantity,
                        onChanged: (_) => _markDirty(),
                        enabled: !_busy,
                        autofocus: true,
                        hintText: _kind == MovementFormKind.adjustment
                            ? l10nOf(context).stockMovementQtyAdjustmentHint
                            : '10',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      flex: 2,
                      child: DakhlField(
                        label: l10nOf(context).stockHistoryColDate,
                        controller: _dateController,
                        kind: DakhlFieldKind.date,
                        onChanged: (_) => _markDirty(),
                        enabled: !_busy,
                      ),
                    ),
                  ],
                ),

              // Notes / Reason Field
              DakhlField(
                label: _kind == MovementFormKind.restock
                    ? l10nOf(context).stockMovementNotesOptional
                    : l10nOf(context).stockMovementReasonLabel,
                controller: _notesController,
                onChanged: (_) => _markDirty(),
                enabled: !_busy,
                maxLines: 2,
                hintText: _kind == MovementFormKind.loss
                    ? l10nOf(context).stockMovementHintLoss
                    : _kind == MovementFormKind.adjustment
                    ? l10nOf(context).stockMovementHintAdjustment
                    : l10nOf(context).stockMovementHintRestock,
              ),

              const SizedBox(height: 8),

              // Information Notice
              Text(
                l10nOf(context).stockMovementInfoNote,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: DakhlTokens.muted, height: 1.5),
              ),

              const SizedBox(height: 20),

              // Action Buttons
              Wrap(
                spacing: 12,
                runSpacing: 8,
                alignment: WrapAlignment.end,
                children: [
                  DakhlButton(
                    label: l10nOf(context).actionCancel,
                    kind: DakhlButtonKind.secondary,
                    onPressed: _busy
                        ? null
                        : () async {
                            final navigator = Navigator.of(context);
                            if (await _confirmDismiss() && mounted) {
                              navigator.pop(false);
                            }
                          },
                  ),
                  DakhlButton(
                    label: l10nOf(context).registerSaveButton,
                    kind: DakhlButtonKind.primary,
                    busy: _busy,
                    onPressed: _busy ? null : _handleSave,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ),
  );
}
