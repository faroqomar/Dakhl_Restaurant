import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import 'components.dart';
import 'dialogs.dart';
import 'icons.dart';
import 'theme.dart';

/// Development-only synthetic component surface; no business repository access.
class Phase01ComponentGallery extends StatefulWidget {
  const Phase01ComponentGallery({super.key});
  @override
  State<Phase01ComponentGallery> createState() =>
      _Phase01ComponentGalleryState();
}

class _Phase01ComponentGalleryState extends State<Phase01ComponentGallery> {
  final _moneyFocus = FocusNode();
  @override
  void dispose() {
    _moneyFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final l10n = l10nOf(context);
      final stack = DakhlTokens.stacked(context, c.maxWidth);
      final width = stack ? c.maxWidth - 28 : (c.maxWidth - 76) / 3;
      Widget section(String title, List<Widget> children) => SizedBox(
        width: width,
        child: DakhlPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              ...children,
            ],
          ),
        ),
      );
      return SingleChildScrollView(
        padding: EdgeInsets.all(DakhlTokens.gutter(c.maxWidth)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.galleryTitle,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            Text(l10n.gallerySubtitle),
            const SizedBox(height: 24),
            Wrap(
              spacing: 14,
              runSpacing: 20,
              children: [
                section(l10n.galleryFieldsSection, [
                  DakhlField(
                    label: l10n.galleryAmountLabel,
                    kind: DakhlFieldKind.money,
                    initialValue: '25,000',
                    focusNode: _moneyFocus,
                  ),
                  DakhlButton(
                    label: l10n.galleryFocusPreview,
                    onPressed: _moneyFocus.requestFocus,
                  ),
                  DakhlField(
                    label: l10n.commonDate,
                    kind: DakhlFieldKind.date,
                    initialValue: '2026/10/27',
                  ),
                  DakhlField(
                    label: l10n.galleryQuantityLabel,
                    kind: DakhlFieldKind.quantity,
                    initialValue: '2',
                  ),
                  DakhlField(
                    label: l10n.galleryInvalidLabel,
                    initialValue: l10n.galleryInvalidValue,
                    errorText: l10n.galleryInvalidError,
                  ),
                  DakhlSelect<String>(
                    label: l10n.gallerySelectLabel,
                    value: 'choice',
                    items: [
                      DropdownMenuItem(
                        value: 'choice',
                        child: Text(l10n.gallerySelectChoice),
                      ),
                    ],
                    onChanged: (_) {},
                  ),
                  DakhlButton(label: l10n.galleryDisabledButton),
                ]),
                section(l10n.galleryStatusSection, [
                  DakhlStatus(
                    message: l10n.galleryStatusSaving,
                    kind: DakhlStatusKind.saving,
                  ),
                  const SizedBox(height: 12),
                  DakhlStatus(
                    message: l10n.galleryStatusSaved,
                    kind: DakhlStatusKind.saved,
                  ),
                  const SizedBox(height: 12),
                  DakhlStatus(
                    message: l10n.galleryStatusError,
                    kind: DakhlStatusKind.error,
                    onRetry: () {},
                    onCancel: () {},
                  ),
                  const SizedBox(height: 16),
                  DakhlButton(
                    label: l10n.actionSaveChanges,
                    busy: true,
                    kind: DakhlButtonKind.primary,
                  ),
                  DakhlButton(
                    label: l10n.galleryShowToast,
                    onPressed: () =>
                        showDakhlToast(context, l10n.galleryStatusSaved),
                  ),
                ]),
                section(l10n.galleryDisplayStatesSection, [
                  const DakhlLoadingState(),
                  const SizedBox(height: 16),
                  DakhlEmptyState(onRetry: () {}),
                  const SizedBox(height: 16),
                  DakhlBadge(l10n.galleryBadgeReady),
                  const SizedBox(height: 16),
                  DakhlButton(
                    label: l10n.commonDiscardTitle,
                    icon: DakhlIconKind.undo,
                    onPressed: () => showDakhlDiscardDialog(context),
                  ),
                  DakhlButton(
                    label: l10n.galleryStandardDialog,
                    onPressed: () => showDakhlDialog<void>(
                      context: context,
                      title: l10n.galleryStandardDialog,
                      body: Text(l10n.gallerySampleBody),
                      actions: [
                        Builder(
                          builder: (context) => DakhlButton(
                            label: l10n.actionClose,
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ]),
              ],
            ),
            const SizedBox(height: 20),
            DakhlFilterBar(
              actions: [
                DakhlButton(
                  label: l10n.actionApplyFilter,
                  onPressed: () {},
                  kind: DakhlButtonKind.primary,
                ),
                DakhlButton(label: l10n.actionClearAll, onPressed: () {}),
              ],
              children: [
                DakhlField(label: l10n.gallerySearch),
                DakhlField(label: l10n.galleryFrom, kind: DakhlFieldKind.date),
                DakhlField(label: l10n.galleryTo, kind: DakhlFieldKind.date),
              ],
            ),
            const SizedBox(height: 16),
            DakhlTable(
              columns: [
                l10n.commonDate,
                l10n.galleryTableDesc,
                l10n.commonAmountIqd,
              ],
              numericColumns: const {0, 2},
              rows: [
                ['2026/10/27', l10n.galleryTableSampleDesc, '125,000'],
              ],
            ),
            const SizedBox(height: 16),
            DakhlPagination(caption: l10n.galleryPagination, onNext: () {}),
          ],
        ),
      );
    },
  );
}
