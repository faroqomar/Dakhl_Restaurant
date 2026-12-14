import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';

import '../l10n/l10n.dart';

import '../catalog/catalog_formatters.dart';
import '../ui/components.dart';
import '../ui/dialogs.dart';
import 'ticket_workspace.dart';

typedef HoldTicketAction = Future<CapabilityResult<void>> Function(
  String label,
  String heldId,
  TicketDraft fresh,
  String savedAt,
);
typedef ResumeTicketAction = Future<CapabilityResult<void>> Function(
  String id,
  String swapId,
  String savedAt,
);

Future<void> showHoldOrderDialog(
  BuildContext context, {
  required Listenable updates,
  required TicketDraft Function() fresh,
  required TicketDraft? Function() active,
  required List<HeldTicket> Function() held,
  required bool Function() needsReadback,
  required HoldTicketAction hold,
  required Future<CapabilityResult<void>> Function() reconcile,
  ValueChanged<bool>? onDirty,
}) async {
  String name = '';
  final heldId = CatalogFormatters.generateId('held');
  final successor = fresh();
  final stamp = CatalogFormatters.currentIsoTimestamp();
  final original = active()?.id;
  bool saving = false, dirty = false;
  String? error;
  StateSetter? update;
  Future<bool> discard() async {
    if (saving || needsReadback()) return false;
    if (!dirty) return true;
    final confirm = await showDakhlDialog<bool>(
      context: context,
      title: l10nOf(context).holdOrderDiscardTitle,
      body: Text(l10nOf(context).holdOrderDiscardBody),
      actions: [
        Builder(
          builder: (ctx) => DakhlButton(
            label: l10nOf(context).holdOrderDiscardButton,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ),
      ],
    );
    if (confirm == true) onDirty?.call(false);
    return confirm == true;
  }

  await showDakhlDialog<void>(
    context: context,
    title: l10nOf(context).salesHoldOrder,
    subtitle: l10nOf(context).holdOrderSubtitle,
    body: StatefulBuilder(
      builder: (ctx, set) {
        update = set;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DakhlField(
              label: l10nOf(context).holdOrderLabelField,
              value: name,
              autofocus: true,
              enabled: !saving && !needsReadback(),
              onChanged: (value) {
                name = value;
                dirty = true;
                onDirty?.call(true);
              },
            ),
            if (error != null) DakhlStatus(message: error!),
          ],
        );
      },
    ),
    actions: [
      StatefulBuilder(
        builder: (ctx, set) => DakhlButton(
          label: needsReadback()
              ? l10nOf(context).holdOrderReverify
              : l10nOf(context).holdOrderSubmit,
          kind: DakhlButtonKind.primary,
          busy: saving,
          onPressed: saving
              ? null
              : () async {
                  saving = true;
                  update?.call(() {});
                  set(() {});
                  CapabilityResult<void> result;
                  try {
                    if (needsReadback()) {
                      result = await reconcile();
                      if (result is CapabilitySuccess<void> &&
                          !(active()?.id == successor.id &&
                              held().any(
                                (h) => h.id == heldId && h.draft.id == original,
                              ))) {
                        result = const CapabilityFailure(
                          'unconfirmed_hold',
                          'Hold was not confirmed.',
                        );
                      }
                    } else {
                      result = await hold(name, heldId, successor, stamp);
                    }
                  } on Object {
                    result = const CapabilityFailure(
                      'unavailable',
                      'Hold unavailable.',
                    );
                  }
                  if (!ctx.mounted) return;
                  saving = false;
                  if (result is CapabilitySuccess<void>) {
                    dirty = false;
                    onDirty?.call(false);
                    Navigator.of(ctx).pop();
                  } else {
                    error = needsReadback()
                        ? l10nOf(context).holdOrderUnconfirmed
                        : CatalogFormatters.errorMessage(
                            result is CapabilityFailure
                                ? result.code
                                : 'unavailable',
                            l10nOf(context),
                          );
                    update?.call(() {});
                    set(() {});
                  }
                },
        ),
      ),
    ],
    canDismiss: discard,
  );
  update = null;
}

Future<void> showHeldOrdersDialog(
  BuildContext context, {
  required Listenable updates,
  required List<HeldTicket> Function() held,
  required TicketDraft? Function() active,
  required bool Function() needsReadback,
  required ResumeTicketAction resume,
  required Future<CapabilityResult<void>> Function(String) delete,
  required Future<CapabilityResult<void>> Function() reconcile,
}) async {
  bool working = false;
  String? error;
  Future<bool> remove(HeldTicket item) async {
    bool saving = false;
    String? failure;
    return await showDakhlDialog<bool>(
          context: context,
          title: l10nOf(context).heldOrdersDeleteTitle,
          body: Text(
            l10nOf(context).heldOrdersDeleteBody(
              heldOrderDisplayLabel(l10nOf(context), item.label),
            ),
          ),
          actions: [
            StatefulBuilder(
              builder: (ctx, set) => Column(
                children: [
                  if (failure != null) DakhlStatus(message: failure!),
                  DakhlButton(
                    label: needsReadback()
                        ? l10nOf(context).heldOrdersReverifyDelete
                        : l10nOf(context).heldOrdersDeleteConfirm,
                    kind: DakhlButtonKind.danger,
                    busy: saving,
                    onPressed: saving
                        ? null
                        : () async {
                            set(() => saving = true);
                            CapabilityResult<void> result;
                            try {
                              if (needsReadback()) {
                                result = await reconcile();
                                if (result is CapabilitySuccess<void> &&
                                    held().any((h) => h.id == item.id)) {
                                  result = const CapabilityFailure(
                                    'unconfirmed_delete',
                                    'Deletion was not confirmed.',
                                  );
                                }
                              } else {
                                result = await delete(item.id);
                              }
                            } on Object {
                              result = const CapabilityFailure(
                                'unavailable',
                                'Deletion unavailable.',
                              );
                            }
                            if (!ctx.mounted) return;
                            set(() {
                              saving = false;
                              failure = result is CapabilitySuccess<void>
                                  ? null
                                  : CatalogFormatters.errorMessage(
                                      result is CapabilityFailure
                                          ? result.code
                                          : 'unavailable',
                                      l10nOf(context),
                                    );
                            });
                            if (result is CapabilitySuccess<void>) {
                              Navigator.of(ctx).pop(true);
                            }
                          },
                  ),
                ],
              ),
            ),
          ],
          canDismiss: () async => !saving && !needsReadback(),
        ) ==
        true;
  }

  await showDakhlDialog<void>(
    context: context,
    title: l10nOf(context).heldOrdersTitle,
    body: StatefulBuilder(
      builder: (ctx, set) => AnimatedBuilder(
        animation: updates,
        builder: (ctx, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (held().isEmpty)
              DakhlEmptyState(
                title: l10nOf(context).heldOrdersEmptyTitle,
                message: l10nOf(context).heldOrdersEmptyMessage,
              ),
            for (final item in held())
              DakhlPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextButton(
                      onPressed: working || needsReadback()
                          ? null
                          : () async {
                              final swap = CatalogFormatters.generateId('held');
                              final stamp =
                                  CatalogFormatters.currentIsoTimestamp();
                              set(() {
                                working = true;
                                error = null;
                              });
                              final result = await resume(item.id, swap, stamp);
                              if (!ctx.mounted) return;
                              if (result is CapabilitySuccess<void>) {
                                Navigator.of(ctx).pop();
                                return;
                              }
                              set(() {
                                working = false;
                                error = CatalogFormatters.errorMessage(
                                  result is CapabilityFailure
                                      ? result.code
                                      : 'unavailable',
                                  l10nOf(context),
                                );
                              });
                            },
                      child: Text(
                        heldOrderDisplayLabel(l10nOf(context), item.label),
                      ),
                    ),
                    Text(
                      l10nOf(context).salesHeldLineSummary(
                        item.draft.lines.length,
                        item.draft.date,
                      ),
                    ),
                    DakhlButton(
                      label: l10nOf(context).heldOrdersDeleteButton(
                        heldOrderDisplayLabel(l10nOf(context), item.label),
                      ),
                      onPressed: working || needsReadback()
                          ? null
                          : () async {
                              await remove(item);
                              if (ctx.mounted) set(() {});
                            },
                    ),
                  ],
                ),
              ),
            if (error != null) DakhlStatus(message: error!),
            if (needsReadback())
              DakhlButton(
                label: l10nOf(context).heldOrdersReverifyAll,
                onPressed: working
                    ? null
                    : () async {
                        set(() => working = true);
                        final result = await reconcile();
                        if (ctx.mounted) {
                          set(() {
                            working = false;
                            error = result is CapabilitySuccess<void>
                                ? null
                                : CatalogFormatters.errorMessage(
                                    result is CapabilityFailure
                                        ? result.code
                                        : 'unavailable',
                                    l10nOf(context),
                                  );
                          });
                        }
                      },
              ),
          ],
        ),
      ),
    ),
    actions: const [],
    canDismiss: () async => !working && !needsReadback(),
  );
}

final _autoHeldLabel = RegExp(r'^طلب (\d+)$');

/// Canonical label persisted for the active ticket that is swapped into the
/// held list when another held order is resumed. Stored data is
/// language-independent; [heldOrderDisplayLabel] localizes it for display.
const heldOrderSwapLabel = 'طلب معلق';

/// Held-order labels are stored data and stay in canonical Arabic. Two
/// automatic labels are shown in the active language: the auto-numbered
/// `طلب N` (written by [TicketWorkspace]) and [heldOrderSwapLabel].
/// User-entered labels are displayed unchanged, with one accepted exception:
/// a user-typed label that exactly matches an automatic label (for example
/// `طلب 3` or `طلب معلق`) is indistinguishable from it and is therefore also
/// displayed translated.
String heldOrderDisplayLabel(AppLocalizations l10n, String stored) {
  if (stored == heldOrderSwapLabel) return l10n.salesSwapDefaultLabel;
  final match = _autoHeldLabel.firstMatch(stored);
  if (match == null) return stored;
  return l10n.heldOrderAutoLabel(int.parse(match.group(1)!));
}
