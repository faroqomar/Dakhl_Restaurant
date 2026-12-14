import 'dart:async';

import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';

import '../l10n/l10n.dart';
import '../ui/components.dart';
import '../ui/dialogs.dart';
import '../ui/theme.dart';
import 'accounts_view_model.dart';

/// Localized persistence status; defaults to Arabic for callers without a
/// [BuildContext].
String accountStatus(AccountsViewModel model, [AppLocalizations? l10n]) {
  final t = l10n ?? l10nForCode('ar');
  return switch (model.state) {
    AccountsState.loading => t.statusAccountsLoading,
    AccountsState.absent => t.statusAccountsAbsent,
    AccountsState.saving => t.statusAccountsSaving,
    AccountsState.saved => t.statusAccountsSaved,
    AccountsState.protected => t.statusAccountsProtected,
    AccountsState.commitUnknown => t.statusAccountsCommitUnknown,
    AccountsState.conflict => t.statusAccountsConflict,
    AccountsState.importReady => t.statusAccountsImportReady,
    AccountsState.recoveryReady => t.statusAccountsRecoveryReady,
    AccountsState.failed => switch (model.failureCode) {
      'unsupported_version' ||
      'unsupported_format' => t.statusAccountsUnsupportedVersion,
      'invalid_payload' ||
      'invalid_workspace' => t.statusAccountsInvalidPayload,
      'payload_too_large' || 'input_too_large' => t.statusAccountsTooLarge,
      'no_previous_copy' => t.statusAccountsNoPrevious,
      'native_open_failed' ||
      'file_unreadable' ||
      'file_unavailable' => t.statusAccountsFileError,
      _ => t.statusAccountsSaveFailed,
    },
  };
}

/// Approved Phase02 persistence states within the existing restaurant shell.
class AccountsSurface extends StatelessWidget {
  const AccountsSurface({super.key, required this.model, this.transfer});
  final AccountsViewModel model;
  final FileTransferCapability? transfer;

  Future<void> _confirm(BuildContext context, {required bool recovery}) async {
    final selected = recovery
        ? model.recoverySelection != null
        : model.pendingImport != null;
    if (!selected) return;
    final t = l10nOf(context);
    final accepted = await showDakhlDialog<bool>(
      context: context,
      title: recovery ? t.accountsRestoreTitle : t.accountsReplaceTitle,
      body: Text(recovery ? t.accountsRestoreBody : t.accountsReplaceBody),
      actions: [
        DakhlButton(
          label: t.actionCancel,
          autofocus: true,
          onPressed: () =>
              Navigator.of(context, rootNavigator: true).pop(false),
        ),
        DakhlButton(
          label: recovery
              ? t.accountsRestorePreviousButton
              : t.accountsReplaceConfirm,
          kind: DakhlButtonKind.primary,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(true),
        ),
      ],
    );
    if (accepted != true) {
      model.cancelImport();
      return;
    }
    if (recovery) {
      await model.confirmRecovery();
    } else {
      await model.confirmImport();
    }
  }

  Future<void> _choose(BuildContext context) async {
    final capability = transfer;
    if (capability == null) return;
    final outcome = await model.pickImport(capability);
    if (!context.mounted ||
        outcome == ImportPickOutcome.cancelled ||
        outcome == ImportPickOutcome.superseded) {
      return;
    }
    if (outcome == ImportPickOutcome.selected && model.pendingImport != null) {
      await _confirm(context, recovery: false);
      return;
    }
    if (model.state != AccountsState.failed) return;
    final t = l10nOf(context);
    final chooseAgain = await showDakhlDialog<bool>(
      context: context,
      title: accountStatus(model, t),
      body: Text(t.accountsCheckFilePrompt),
      actions: [
        DakhlButton(
          label: t.actionCancel,
          autofocus: true,
          onPressed: () =>
              Navigator.of(context, rootNavigator: true).pop(false),
        ),
        DakhlButton(
          label: t.accountsChooseAnotherFile,
          kind: DakhlButtonKind.primary,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(true),
        ),
      ],
    );
    if (chooseAgain == true && context.mounted) await _choose(context);
  }

  Future<void> _previous(BuildContext context) async {
    await model.selectPrevious();
    if (context.mounted && model.recoverySelection != null) {
      await _confirm(context, recovery: true);
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: model,
    builder: (context, _) => _buildBody(context, l10nOf(context)),
  );

  Widget _buildBody(BuildContext context, AppLocalizations t) => LayoutBuilder(
    builder: (context, constraints) => SingleChildScrollView(
      padding: EdgeInsets.all(DakhlTokens.gutter(constraints.maxWidth)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              t.accountsPageTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          const SizedBox(height: 20),
          DakhlPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    t.accountsSectionTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                const SizedBox(height: 16),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    accountStatus(model, t),
                    style: TextStyle(
                      color:
                          model.state == AccountsState.failed ||
                              model.state == AccountsState.protected ||
                              model.state == AccountsState.commitUnknown
                          ? DakhlTokens.red
                          : DakhlTokens.ink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (model.state == AccountsState.failed)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(t.accountsFailedHint),
                  ),
                if (model.state == AccountsState.protected)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(t.accountsProtectedHint),
                  ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    DakhlButton(
                      label: t.accountsSaveButton,
                      kind: DakhlButtonKind.primary,
                      onPressed:
                          model.canMutate &&
                              model.pendingImport == null &&
                              model.recoverySelection == null
                          ? () => unawaited(model.save())
                          : null,
                    ),
                    DakhlButton(
                      label: t.accountsImportButton,
                      onPressed: model.canImport && transfer != null
                          ? () => unawaited(_choose(context))
                          : null,
                    ),
                    DakhlButton(
                      label: t.accountsExportButton,
                      onPressed:
                          !model.busy &&
                              model.document != null &&
                              transfer != null
                          ? () => unawaited(model.exportTo(transfer!))
                          : null,
                    ),
                    DakhlButton(
                      label: t.accountsRestorePreviousButton,
                      onPressed: model.canSelectRecovery
                          ? () => unawaited(_previous(context))
                          : null,
                    ),
                  ],
                ),
                if (model.pendingImport != null ||
                    model.recoverySelection != null) ...[
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      DakhlButton(
                        label: model.recoverySelection != null
                            ? t.accountsRestorePreviousButton
                            : t.accountsReplaceConfirm,
                        kind: DakhlButtonKind.primary,
                        onPressed:
                            !model.busy &&
                                !model.needsAuthorityReload &&
                                model.state != AccountsState.commitUnknown
                            ? () => unawaited(
                                _confirm(
                                  context,
                                  recovery: model.recoverySelection != null,
                                ),
                              )
                            : null,
                      ),
                      DakhlButton(
                        label: t.actionCancel,
                        onPressed:
                            !model.busy &&
                                !model.needsAuthorityReload &&
                                model.state != AccountsState.commitUnknown
                            ? model.cancelImport
                            : null,
                      ),
                    ],
                  ),
                ],
                if (model.needsWriteReadback ||
                    model.state == AccountsState.commitUnknown ||
                    model.state == AccountsState.conflict ||
                    model.state == AccountsState.protected ||
                    model.state == AccountsState.failed) ...[
                  const SizedBox(height: 16),
                  DakhlButton(
                    label:
                        model.needsWriteReadback ||
                            model.state == AccountsState.commitUnknown
                        ? t.actionReverify
                        : t.actionRetry,
                    onPressed: model.busy
                        ? null
                        : () => unawaited(
                            model.needsWriteReadback ||
                                    model.state == AccountsState.commitUnknown
                                ? model.reconcile()
                                : model.needsAuthorityReload
                                ? model.retry()
                                : model.state == AccountsState.protected
                                ? model.initialize()
                                : model.hasReadOnlyRetry
                                ? model.retry()
                                : model.pendingImport != null
                                ? _confirm(context, recovery: false)
                                : model.recoverySelection != null
                                ? _confirm(context, recovery: true)
                                : model.retry(),
                          ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
