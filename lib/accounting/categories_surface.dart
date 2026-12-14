import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';

import '../l10n/l10n.dart';
import '../ui/dakhl_ui.dart';
import 'categories_view_model.dart';

Future<CategoryRecord?> showCategoryEditor(
  BuildContext context, {
  required CategoriesViewModel model,
  required CategoryDraft draft,
  required bool Function() canWrite,
}) => showDialog<CategoryRecord>(
  context: context,
  barrierDismissible: false,
  builder: (_) =>
      _CategoryEditor(model: model, draft: draft, canWrite: canWrite),
);

/// Approved C4 category presentation; mutations remain in the app ViewModel.
class CategoriesSurface extends StatelessWidget {
  const CategoriesSurface({
    super.key,
    required this.model,
    required this.canWrite,
  });
  final CategoriesViewModel model;
  final bool Function() canWrite;

  Future<void> _edit(BuildContext context, [CategoryRecord? record]) async {
    if (!canWrite() || model.busy) return;
    final draft = record == null
        ? model.newCategoryDraft()
        : model.editCategoryDraft(record.id);
    if (draft == null) return;
    await showCategoryEditor(
      context,
      model: model,
      draft: draft,
      canWrite: canWrite,
    );
  }

  Future<void> _classify(
    BuildContext context,
    CategoryRecord row,
    CategoryType type,
  ) async {
    if (!canWrite() || model.busy) return;
    final result = await model.setCategoryType(row.id, type);
    if (context.mounted && result is! CapabilitySuccess<CategoryRecord>) {
      showDakhlToast(context, l10nOf(context).categoriesSaveFailedToast);
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: model,
    builder: (context, _) => LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 1200
            ? 4
            : width >= 760
            ? 2
            : 1;
        final rows = model.allCategories;
        final l10n = l10nOf(context);
        return SingleChildScrollView(
          padding: EdgeInsets.all(DakhlTokens.gutter(width)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 20,
                runSpacing: 12,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.categoriesBreadcrumb),
                      Text(
                        l10n.categoriesTitle,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      Text(l10n.categoriesSubtitle),
                    ],
                  ),
                  FilledButton.icon(
                    onPressed: canWrite() && !model.busy
                        ? () => _edit(context)
                        : null,
                    icon: const Icon(Icons.add),
                    label: Text(l10n.categoriesAddButton),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (model.busy) const LinearProgressIndicator(),
              if (model.lastErrorCode != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(l10n.categoriesSaveFailedBanner),
                ),
              DakhlPanel(
                child: LayoutBuilder(
                  builder: (context, panel) => Wrap(
                    spacing: 24,
                    runSpacing: 16,
                    children: [
                      if (rows.isEmpty) Text(l10n.categoriesEmpty),
                      for (final row in rows)
                        SizedBox(
                          width:
                              ((panel.maxWidth - (columns - 1) * 24) / columns)
                                  .clamp(0, double.infinity),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: DakhlTokens.line),
                              ),
                            ),
                            child: Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                Text(
                                  l10n.displayCategoryName(row.id, row.name),
                                ),
                                DropdownButton<CategoryType>(
                                  value: row.type,
                                  onChanged: canWrite() && !model.busy
                                      ? (value) {
                                          if (value != null) {
                                            _classify(context, row, value);
                                          }
                                        }
                                      : null,
                                  items: [
                                    DropdownMenuItem(
                                      value: CategoryType.primary,
                                      child: Text(l10n.categoriesTypePrimary),
                                    ),
                                    DropdownMenuItem(
                                      value: CategoryType.additional,
                                      child: Text(
                                        l10n.categoriesTypeAdditional,
                                      ),
                                    ),
                                  ],
                                ),
                                if (row.isBuiltIn)
                                  Text(l10n.categoriesBuiltInLabel)
                                else
                                  OutlinedButton(
                                    onPressed: canWrite() && !model.busy
                                        ? () => _edit(context, row)
                                        : null,
                                    child: Text(
                                      row.isArchived
                                          ? l10n.categoriesEditEnable
                                          : l10n.categoriesEditDisable,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

class _CategoryEditor extends StatefulWidget {
  const _CategoryEditor({
    required this.model,
    required this.draft,
    required this.canWrite,
  });
  final CategoriesViewModel model;
  final CategoryDraft draft;
  final bool Function() canWrite;
  @override
  State<_CategoryEditor> createState() => _CategoryEditorState();
}

class _CategoryEditorState extends State<_CategoryEditor> {
  late final TextEditingController _name = TextEditingController(
    text: widget.draft.name,
  );
  final _builtInName = TextEditingController();
  bool _busy = false, _changed = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.draft.isBuiltIn) {
      _builtInName.text = l10nOf(context)
          .displayCategoryName(widget.draft.id, widget.draft.name);
    }
  }

  Future<bool> _dismiss() async =>
      !_busy && (!_changed || await showDakhlDiscardDialog(context));
  Future<void> _save() async {
    if (_busy || !widget.canWrite()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    widget.draft.name = _name.text;
    try {
      final result = await widget.model.saveCategory(widget.draft);
      if (!mounted) return;
      if (result is CapabilitySuccess<CategoryRecord>) {
        Navigator.of(context).pop(result.value);
        return;
      }
      final l10n = l10nOf(context);
      setState(() {
        _error = switch (result) {
          CapabilityFailure(:final code) when code == 'invalid_name' =>
            l10n.categoriesErrInvalidName,
          CapabilityFailure(:final code) when code == 'duplicate_name' =>
            l10n.categoriesErrDuplicateName,
          _ => l10n.categoriesErrGeneric,
        };
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _builtInName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = l10nOf(context);
    return PopScope<CategoryRecord>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (!didPop && await _dismiss() && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: DakhlDialog(
        title: widget.draft.isExisting
            ? l10n.categoriesDialogEditTitle
            : l10n.categoriesDialogAddTitle,
        onClose: _busy
            ? null
            : () async {
                if (await _dismiss() && context.mounted) {
                  Navigator.of(context).pop();
                }
              },
        body: SizedBox(
          width: 520,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.categoriesDialogHintText),
              const SizedBox(height: 24),
              TextField(
                // Built-in names are stored in Arabic; show the translated
                // name read-only. Saving still copies the untouched stored
                // value from _name, never this display text.
                controller: widget.draft.isBuiltIn ? _builtInName : _name,
                autofocus: true,
                enabled: !_busy && !widget.draft.isBuiltIn,
                maxLength: 80,
                decoration: InputDecoration(
                  labelText: l10n.categoriesNameLabel,
                  hintText: l10n.categoriesNamePlaceholder,
                ),
                onChanged: (_) => _changed = true,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<CategoryType>(
                initialValue: widget.draft.type,
                decoration: InputDecoration(
                  labelText: l10n.categoriesTypeLabel,
                ),
                items: [
                  DropdownMenuItem(
                    value: CategoryType.primary,
                    child: Text(l10n.categoriesTypePrimary),
                  ),
                  DropdownMenuItem(
                    value: CategoryType.additional,
                    child: Text(l10n.categoriesTypeAdditional),
                  ),
                ],
                onChanged: _busy
                    ? null
                    : (value) {
                        if (value != null) {
                          widget.draft.type = value;
                          _changed = true;
                        }
                      },
              ),
              if (widget.draft.isExisting && !widget.draft.isBuiltIn)
                SwitchListTile(
                  title: Text(l10n.categoriesActiveToggle),
                  value: !widget.draft.isArchived,
                  onChanged: _busy
                      ? null
                      : (enabled) => setState(() {
                          widget.draft.isArchived = !enabled;
                          _changed = true;
                        }),
                ),
              const SizedBox(height: 16),
              Text(l10n.categoriesDialogFooterNote),
              if (_error != null)
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: _busy
                ? null
                : () async {
                    if (await _dismiss() && context.mounted) {
                      Navigator.of(context).pop();
                    }
                  },
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            onPressed: _busy || !widget.canWrite() ? null : _save,
            child: Text(
              _busy ? l10n.categoriesSavingButton : l10n.categoriesSaveButton,
            ),
          ),
        ],
      ),
    );
  }
}
