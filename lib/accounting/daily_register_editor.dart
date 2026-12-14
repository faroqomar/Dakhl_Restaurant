import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';

import '../l10n/l10n.dart';
import '../ui/dakhl_ui.dart';

enum DailyRegisterField { remaining, balance, total }

typedef DailyRegisterCommit = Future<CapabilityResult<void>> Function({
  required String amount,
  required bool automatic,
  required bool clear,
  required String reason,
});
Future<void> showDailyRegisterEditor(
  BuildContext context, {
  required DailyRegisterField field,
  required String date,
  required String initialAmount,
  required DailyRegisterCommit commit,
  required bool Function() needsReadback,
  bool automatic = false,
  bool canClear = false,
}) => showDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (_) => _DailyRegisterEditor(
    field: field,
    date: date,
    initialAmount: initialAmount,
    commit: commit,
    needsReadback: needsReadback,
    automatic: automatic,
    canClear: canClear,
  ),
);

class _DailyRegisterEditor extends StatefulWidget {
  const _DailyRegisterEditor({
    required this.field,
    required this.date,
    required this.initialAmount,
    required this.commit,
    required this.needsReadback,
    required this.automatic,
    required this.canClear,
  });
  final DailyRegisterField field;
  final String date, initialAmount;
  final DailyRegisterCommit commit;
  final bool Function() needsReadback;
  final bool automatic, canClear;
  @override
  State<_DailyRegisterEditor> createState() => _DailyRegisterEditorState();
}

class _DailyRegisterEditorState extends State<_DailyRegisterEditor> {
  late final _amount = TextEditingController(text: widget.initialAmount);
  final _reason = TextEditingController();
  late bool _automatic = widget.automatic;
  bool _working = false, _dirty = false;
  String? _error;
  bool get _pending => widget.needsReadback();
  String _title(AppLocalizations l10n) => switch (widget.field) {
    DailyRegisterField.remaining => l10n.registerRemainingTitle,
    DailyRegisterField.balance => l10n.registerBalanceTitle,
    DailyRegisterField.total => l10n.registerTotalTitle,
  };
  Future<void> _close() async {
    if (_working || _pending) return;
    if (!_dirty || await showDakhlDiscardDialog(context)) {
      if (mounted) Navigator.of(context).pop();
    }
  }

  Future<void> _save({bool clear = false}) async {
    if (_working) return;
    final l10n = l10nOf(context);
    setState(() => _working = true);
    try {
      final result = await widget.commit(
        amount: _amount.text,
        automatic: _automatic,
        clear: clear,
        reason: _reason.text,
      );
      if (!mounted) return;
      if (result is CapabilitySuccess<void>) {
        Navigator.of(context).pop();
        return;
      }
      setState(
        () => _error = _pending
            ? l10n.registerErrPending
            : l10n.registerErrGeneric,
      );
    } on Object {
      if (mounted) setState(() => _error = l10n.registerErrComplete);
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  @override
  void dispose() {
    _amount.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = !_working && !_pending;
    final l10n = l10nOf(context);
    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: DakhlDialog(
        title: _title(l10n),
        subtitle: l10n.registerSubtitle(widget.date),
        onClose: enabled ? _close : null,
        body: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.field == DailyRegisterField.total)
              CheckboxListTile(
                title: Text(l10n.registerAutomaticLabel),
                value: _automatic,
                onChanged: enabled
                    ? (value) => setState(() {
                        _automatic = value ?? false;
                        _dirty = true;
                      })
                    : null,
              ),
            TextField(
              controller: _amount,
              enabled:
                  enabled &&
                  !(widget.field == DailyRegisterField.total && _automatic),
              keyboardType: const TextInputType.numberWithOptions(signed: true),
              decoration: InputDecoration(
                labelText: widget.field == DailyRegisterField.remaining
                    ? l10n.registerRemainingAmountLabel
                    : widget.field == DailyRegisterField.total
                    ? l10n.registerManualTotalLabel
                    : l10n.registerBalanceAmountLabel,
              ),
              onChanged: (_) => _dirty = true,
            ),
            const SizedBox(height: 16),
            if (widget.field != DailyRegisterField.remaining)
              TextField(
                controller: _reason,
                enabled: enabled,
                decoration: InputDecoration(
                  labelText: l10n.commonCorrectionReason,
                ),
                onChanged: (_) => _dirty = true,
              ),
            const SizedBox(height: 16),
            Text(switch (widget.field) {
              DailyRegisterField.remaining => l10n.registerRemainingHelp,
              DailyRegisterField.balance => l10n.registerBalanceHelp,
              DailyRegisterField.total => l10n.registerTotalHelp,
            }),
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
          if (widget.field == DailyRegisterField.balance && widget.canClear)
            TextButton(
              onPressed: enabled ? () => _save(clear: true) : null,
              child: Text(l10n.registerClearBalanceButton),
            ),
          FilledButton(
            onPressed: _working ? null : _save,
            child: Text(
              _pending ? l10n.actionReverify : l10n.registerSaveButton,
            ),
          ),
        ],
      ),
    );
  }
}
