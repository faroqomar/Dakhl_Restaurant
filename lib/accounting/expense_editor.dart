import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';
import 'package:madar_domain/madar_domain.dart';

import '../l10n/l10n.dart';
import '../ui/dakhl_ui.dart';
import 'expense_editor_controller.dart';

Future<void> showExpenseEditor(
  BuildContext context, {
  required ExpenseEditorController controller,
  Future<String?> Function()? onAddCategory,
}) => showDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (_) =>
      _ExpenseEditor(controller: controller, onAddCategory: onAddCategory),
);

class _ExpenseEditor extends StatefulWidget {
  const _ExpenseEditor({required this.controller, this.onAddCategory});
  final ExpenseEditorController controller;
  final Future<String?> Function()? onAddCategory;
  @override
  State<_ExpenseEditor> createState() => _ExpenseEditorState();
}

class _ExpenseEditorState extends State<_ExpenseEditor> {
  ExpenseEditorController get model => widget.controller;
  late final _amount = TextEditingController(text: model.amount),
      _daily = TextEditingController(text: model.daily),
      _cash = TextEditingController(text: model.cash),
      _note = TextEditingController(text: model.note),
      _date = TextEditingController(text: model.date),
      _reason = TextEditingController();
  bool _working = false, _dirty = false;
  String? _error;
  Future<void> _close() async {
    if (_working || model.pending) return;
    if (!_dirty || await showDakhlDiscardDialog(context)) {
      if (mounted) Navigator.of(context).pop();
    }
  }

  Future<void> _save({bool delete = false}) async {
    if (_working) return;
    final l10n = l10nOf(context);
    if (delete) {
      final confirmed = await showDakhlDialog<bool>(
        context: context,
        title: l10n.expenseDeleteTitle,
        body: Text(l10n.expenseDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.expenseDeleteButton),
          ),
        ],
      );
      if (confirmed != true || !mounted) return;
    }
    model.amount = _amount.text;
    model.daily = _daily.text;
    model.cash = _cash.text;
    model.date = _date.text;
    model.note = _note.text;
    model.reason = _reason.text;
    setState(() => _working = true);
    final result = await model.save(delete: delete);
    if (!mounted) return;
    if (result is CapabilitySuccess<void>) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _working = false;
      _error = model.pending ? l10n.expenseErrPending : l10n.expenseErrGeneric;
    });
  }

  @override
  void dispose() {
    for (final c in [_amount, _daily, _cash, _note, _date, _reason]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = !_working && !model.pending;
    final l10n = l10nOf(context);
    void changed(String _) {
      _dirty = true;
    }

    Widget field(
      TextEditingController controller,
      String label, {
      bool money = false,
    }) => Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        enabled: enabled,
        keyboardType: money ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(labelText: label),
        onChanged: changed,
      ),
    );
    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: DakhlDialog(
        title: model.original == null
            ? l10n.expenseDialogAddTitle
            : l10n.expenseDialogEditTitle,
        onClose: enabled ? _close : null,
        body: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            field(_date, l10n.expenseDateLabel),
            DropdownButtonFormField<String>(
              key: ValueKey(model.categoryId),
              initialValue: model.categoryId,
              decoration: InputDecoration(labelText: l10n.expenseCategoryLabel),
              items: [
                for (final c in model.categories)
                  DropdownMenuItem(
                    value: c['id']! as String,
                    child: Text(
                      l10n.displayCategoryName(
                        c['id'] as String?,
                        c['name'] as String?,
                      ),
                    ),
                  ),
              ],
              onChanged: enabled
                  ? (value) {
                      if (value != null) {
                        setState(() {
                          model.categoryId = value;
                          _dirty = true;
                        });
                      }
                    }
                  : null,
            ),
            if (widget.onAddCategory != null)
              TextButton(
                onPressed: enabled
                    ? () async {
                        final id = await widget.onAddCategory!();
                        if (mounted && id != null) {
                          setState(() {
                            model.categoryId = id;
                            _dirty = true;
                          });
                        }
                      }
                    : null,
                child: Text(l10n.categoriesAddButton),
              ),
            const SizedBox(height: 14),
            field(_amount, l10n.commonAmountIqd, money: true),
            DropdownButtonFormField<FundingSource>(
              initialValue: model.source,
              decoration: InputDecoration(labelText: l10n.expenseFundingLabel),
              items: [
                DropdownMenuItem(
                  value: FundingSource.daily,
                  child: Text(l10n.expenseFundingDaily),
                ),
                DropdownMenuItem(
                  value: FundingSource.cash,
                  child: Text(l10n.expenseFundingCash),
                ),
                DropdownMenuItem(
                  value: FundingSource.shared,
                  child: Text(l10n.expenseFundingShared),
                ),
              ],
              onChanged: enabled
                  ? (value) {
                      if (value != null) {
                        setState(() {
                          model.source = value;
                          _dirty = true;
                        });
                      }
                    }
                  : null,
            ),
            const SizedBox(height: 14),
            if (model.source == FundingSource.shared) ...[
              field(_daily, l10n.expenseDailyShareLabel, money: true),
              field(_cash, l10n.expenseCashShareLabel, money: true),
            ],
            field(_note, l10n.commonNotesOptional),
            if (model.original != null)
              field(_reason, l10n.commonCorrectionReason),
            if (!model.editable) Text(l10n.expenseUneditableNote),
            if (_error != null)
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: enabled ? _close : null,
            child: Text(l10n.actionCancel),
          ),
          if (model.original != null)
            TextButton(
              onPressed: enabled && model.editable
                  ? () => _save(delete: true)
                  : null,
              child: Text(l10n.expenseDeleteButton),
            ),
          FilledButton(
            onPressed: !_working && model.editable ? _save : null,
            child: Text(
              model.pending ? l10n.actionReverify : l10n.expenseSaveButton,
            ),
          ),
        ],
      ),
    );
  }
}
