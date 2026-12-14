import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';

import '../catalog/catalog_formatters.dart';
import '../l10n/l10n.dart';
import '../ui/dakhl_ui.dart';
import 'daily_transfer_editor_controller.dart';

Future<void> showDailyTransferEditor(
  BuildContext context, {
  required DailyTransferEditorController controller,
}) => showDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (_) => _DailyTransferEditor(controller: controller),
);

class _DailyTransferEditor extends StatefulWidget {
  const _DailyTransferEditor({required this.controller});
  final DailyTransferEditorController controller;
  @override
  State<_DailyTransferEditor> createState() => _DailyTransferEditorState();
}

class _DailyTransferEditorState extends State<_DailyTransferEditor> {
  DailyTransferEditorController get model => widget.controller;
  late final _amount = TextEditingController(text: model.amount);
  final _reason = TextEditingController();
  bool _busy = false, _dirty = false;
  String? _error;
  Future<void> _close() async {
    if (_busy || model.pending) return;
    if (!_dirty || await showDakhlDiscardDialog(context)) {
      if (mounted) Navigator.of(context).pop();
    }
  }

  Future<void> _save({bool delete = false}) async {
    if (_busy) return;
    final l10n = l10nOf(context);
    if (delete && !model.pending) {
      final confirmed = await showDakhlDialog<bool>(
        context: context,
        title: l10n.transferDeleteTitle,
        body: Text(l10n.transferDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.actionConfirmDelete),
          ),
        ],
      );
      if (confirmed != true || !mounted) return;
    }
    model.amount = _amount.text;
    model.reason = _reason.text;
    setState(() => _busy = true);
    final result = await model.save(delete: delete);
    if (!mounted) return;
    if (result is CapabilitySuccess<void>) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _busy = false;
      _error = model.pending
          ? l10n.transferErrPending
          : l10n.transferErrGeneric;
    });
  }

  @override
  void dispose() {
    _amount.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editable = !_busy && !model.pending && model.editable;
    final l10n = l10nOf(context);
    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: DakhlDialog(
        title: model.original == null
            ? l10n.transferDialogAddTitle
            : l10n.transferDialogEditTitle,
        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.transferFromDay(model.date)),
              Text(
                l10n.transferAvailableDaily(
                  model.available == null
                      ? l10n.transferAvailableNotRecorded
                      : l10n.accountingAmountIqd(
                          CatalogFormatters.formatPrice(
                            model.available!.toInt(),
                          ),
                        ),
                ),
              ),
              Text(l10n.transferOneStepNote),
              const SizedBox(height: 12),
              TextField(
                controller: _amount,
                enabled: editable,
                keyboardType: TextInputType.number,
                onChanged: (_) => _dirty = true,
                decoration: InputDecoration(
                  labelText: l10n.transferAmountLabel,
                ),
              ),
              if (model.original != null) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _reason,
                  enabled: editable,
                  onChanged: (_) => _dirty = true,
                  maxLength: 500,
                  decoration: InputDecoration(
                    labelText: l10n.commonCorrectionReason,
                  ),
                ),
              ],
              if (!model.editable) Text(l10n.transferUneditableNote),
              if (_error != null) Text(_error!, semanticsLabel: _error),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: _busy || model.pending ? null : _close,
            child: Text(l10n.actionCancel),
          ),
          if (model.original != null)
            TextButton(
              onPressed: editable ? () => _save(delete: true) : null,
              child: Text(l10n.transferDeleteButton),
            ),
          FilledButton(
            onPressed: _busy || !model.editable ? null : _save,
            child: Text(
              model.pending
                  ? l10n.actionReverify
                  : model.original == null
                  ? l10n.transferConfirmButton
                  : l10n.transferSaveEditButton,
            ),
          ),
        ],
      ),
    );
  }
}
