import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';

import '../catalog/catalog_formatters.dart';
import '../l10n/l10n.dart';
import '../ui/dakhl_ui.dart';
import 'day_date_correction_controller.dart';
import 'day_date_correction_commands.dart';

Future<void> showDayDateEditor(
  BuildContext context, {
  required DayDateCorrectionController controller,
  required String initialDate,
  required Future<void> Function() onApplied,
}) => showDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (_) => _DayDateEditor(
    controller: controller,
    initialDate: initialDate,
    onApplied: onApplied,
  ),
);

class _DayDateEditor extends StatefulWidget {
  const _DayDateEditor({
    required this.controller,
    required this.initialDate,
    required this.onApplied,
  });
  final DayDateCorrectionController controller;
  final String initialDate;
  final Future<void> Function() onApplied;
  @override
  State<_DayDateEditor> createState() => _DayDateEditorState();
}

class _DayDateEditorState extends State<_DayDateEditor> {
  late final _from = TextEditingController(text: widget.initialDate);
  late final _end = TextEditingController(text: widget.initialDate);
  late final _to = TextEditingController(text: widget.initialDate);
  final _reason = TextEditingController();
  bool _range = false, _busy = false, _dirty = false;
  String? _error;
  DayDateCorrectionCommand? _captured;
  bool get _pending => widget.controller.needsReadback;
  Map<String, String> get _mapping => widget.controller
      .preview(
        from: _from.text.trim(),
        to: _to.text.trim(),
        end: _range ? _end.text.trim() : null,
      )
      .mapping;
  Future<void> _close() async {
    if (_busy || _pending) return;
    if (!_dirty || await showDakhlDiscardDialog(context)) {
      if (mounted) Navigator.of(context).pop();
    }
  }

  Future<void> _save() async {
    if (_busy) return;
    final l10n = l10nOf(context);
    setState(() => _busy = true);
    try {
      if (!_pending) {
        _captured = widget.controller.capture(
          operationId: CatalogFormatters.generateId('day-date'),
          from: _from.text.trim(),
          to: _to.text.trim(),
          end: _range ? _end.text.trim() : null,
          reason: _reason.text.trim(),
          recordedAt: CatalogFormatters.currentIsoTimestamp(),
        );
      }
      final result = _pending
          ? await widget.controller.retry()
          : await widget.controller.submit(_captured!);
      if (result is DurableCommandSuccess || result is DurableCommandReplayed) {
        await widget.onApplied();
        if (mounted) Navigator.of(context).pop();
      } else if (mounted) {
        setState(() => _error = l10n.dayDateErrConfirm);
      }
    } on Object {
      if (mounted) {
        setState(() => _error = l10n.dayDateErrInput);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _from.dispose();
    _end.dispose();
    _to.dispose();
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = !_busy && !_pending;
    final l10n = l10nOf(context);
    Map<String, String>? mapping;
    try {
      mapping = _mapping;
    } on Object {
      /* Invalid draft stays editable. */
    }
    void changed() => setState(() {
      _dirty = true;
      _error = null;
    });
    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: DakhlDialog(
        title: l10n.dayDateTitle,
        subtitle: l10n.dayDateSubtitle,
        onClose: enabled ? _close : null,
        body: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _from,
              enabled: enabled,
              decoration: InputDecoration(labelText: l10n.dayDateFromLabel),
              onChanged: (_) => changed(),
            ),
            CheckboxListTile(
              title: Text(l10n.dayDateRangeToggle),
              value: _range,
              onChanged: enabled
                  ? (value) {
                      _range = value ?? false;
                      changed();
                    }
                  : null,
            ),
            if (_range)
              TextField(
                controller: _end,
                enabled: enabled,
                decoration: InputDecoration(
                  labelText: l10n.dayDateRangeEndLabel,
                ),
                onChanged: (_) => changed(),
              ),
            TextField(
              controller: _to,
              enabled: enabled,
              decoration: InputDecoration(labelText: l10n.dayDateToLabel),
              onChanged: (_) => changed(),
            ),
            const SizedBox(height: 12),
            if (mapping != null) ...[
              Text(l10n.dayDatePreviewTitle),
              for (final entry in mapping.entries.take(20))
                // Intentional: the row is laid out LTR (old date, then new
                // date), but the arrow follows the reader's language — `→` in
                // English, `←` in Arabic, matching the historical Arabic UI.
                Text(
                  '${entry.key} ${l10n.isRtl ? '←' : '→'} ${entry.value}',
                  textDirection: TextDirection.ltr,
                ),
              if (mapping.length > 20)
                Text(l10n.dayDatePreviewMore(mapping.length - 20)),
            ] else
              Text(l10n.dayDatePreviewPrompt),
            TextField(
              controller: _reason,
              enabled: enabled,
              decoration: InputDecoration(labelText: l10n.dayDateReasonLabel),
              onChanged: (_) => changed(),
            ),
            const SizedBox(height: 12),
            Text(l10n.dayDateScopeNote),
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
          FilledButton(
            onPressed: _busy || (!_pending && mapping == null) ? null : _save,
            child: Text(
              _pending ? l10n.actionReverify : l10n.dayDateConfirmButton,
            ),
          ),
        ],
      ),
    );
  }
}
