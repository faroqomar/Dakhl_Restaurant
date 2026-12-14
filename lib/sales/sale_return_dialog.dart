import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';

import '../l10n/l10n.dart';

import '../catalog/catalog_formatters.dart';
import '../ui/components.dart';
import '../ui/dialogs.dart';
import 'return_proposal.dart';
import 'sales_history_view_model.dart';

Future<bool?> showSaleReturnDialog(
  BuildContext context,
  SalesHistoryViewModel model,
) {
  final key = GlobalKey<_SaleReturnFormState>();
  return showDakhlDialog<bool>(
    context: context,
    title: l10nOf(context)
        .saleReturnDialogTitle('${model.selected?['number'] ?? ''}'),
    subtitle: l10nOf(context).saleReturnDialogSubtitle,
    body: _SaleReturnForm(key: key, model: model),
    actions: const [],
    canDismiss: () async => await key.currentState?.canDismiss() ?? true,
  );
}

class _SaleReturnForm extends StatefulWidget {
  const _SaleReturnForm({super.key, required this.model});
  final SalesHistoryViewModel model;
  @override
  State<_SaleReturnForm> createState() => _SaleReturnFormState();
}

class _SaleReturnFormState extends State<_SaleReturnForm> {
  final _quantities = <String, TextEditingController>{};
  final _restock = <String>{};
  final _reason = TextEditingController();
  late final TextEditingController _date;
  bool _confirmed = false, _dirty = false, _saving = false;
  String? _error;
  String get _today => CatalogFormatters.today().toString();
  @override
  void initState() {
    super.initState();
    _date = TextEditingController(text: _today);
    for (final line in widget.model.returnAvailability.where(
      (line) => line.remainingUnits > BigInt.zero,
    )) {
      _quantities[line.productId] = TextEditingController(text: '0');
    }
    widget.model.addListener(_changed);
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  void _edited() {
    setState(() {
      _dirty = true;
      _confirmed = false;
      _error = null;
    });
  }

  List<ReturnLineRequest> _requests() => [
    for (final entry in _quantities.entries)
      if (CatalogFormatters.parseQuantity(
            entry.value.text.isEmpty ? '0' : entry.value.text,
          ) >
          BigInt.zero)
        ReturnLineRequest(
          productId: entry.key,
          quantityUnits: CatalogFormatters.parseQuantity(entry.value.text),
          restock: _restock.contains(entry.key),
        ),
  ];
  ReturnQuote? _quote() {
    final lines = _requests();
    return lines.isEmpty ? null : widget.model.quoteReturn(lines);
  }

  Future<bool> canDismiss() async {
    if (_saving || widget.model.pendingReturn) return false;
    if (!_dirty) return true;
    return await showDakhlDialog<bool>(
          context: context,
          title: l10nOf(context).saleReturnDiscardTitle,
          body: Text(l10nOf(context).saleReturnDiscardBody),
          actions: [
            Builder(
              builder: (ctx) => DakhlButton(
                label: l10nOf(context).holdOrderDiscardButton,
                kind: DakhlButtonKind.danger,
                onPressed: () => Navigator.of(ctx).pop(true),
              ),
            ),
          ],
        ) ==
        true;
  }

  Future<void> _submit() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final result = await widget.model.returnSale(
        date: _date.text,
        today: _today,
        reason: _reason.text,
        lines: widget.model.pendingReturn ? const [] : _requests(),
        cashConfirmed: _confirmed,
      );
      if (!mounted) return;
      if (result is CapabilitySuccess<void>) {
        _dirty = false;
        Navigator.of(context).pop(true);
      } else {
        setState(
          () => _error = _returnError(
            result is CapabilityFailure ? result.code : 'unavailable',
          ),
        );
      }
    } on Object {
      if (mounted) {
        setState(() => _error = l10nOf(context).saleReturnInputError);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String _returnError(String? code) => switch (code) {
    'cash_confirmation_required' => l10nOf(context).saleReturnErrCashConfirm,
    'cross_cutover_source_has_no_post_cutover_journal' => l10nOf(
      context,
    ).saleReturnErrNoJournal,
    'cutover_gated' ||
    'return_unavailable' => l10nOf(context).saleReturnErrUnavailable,
    'commit_unknown' => l10nOf(context).saleReturnErrCommitUnknown,
    'stale_authority_fence' ||
    'account_lineage_mismatch' => l10nOf(context).saleReturnErrStale,
    _ => l10nOf(context).saleReturnErrGeneric,
  };
  @override
  Widget build(BuildContext context) {
    final model = widget.model;
    final blocked = _saving || model.busy || model.pendingReturn;
    ReturnQuote? quote;
    String? previewError;
    try {
      quote = _quote();
    } on Object {
      previewError = l10nOf(context).saleReturnPreviewError;
    }
    final validDate = model.validReturnDate(_date.text, _today);
    final canSubmit =
        model.pendingReturn ||
        (quote != null &&
            previewError == null &&
            _confirmed &&
            _reason.text.trim().isNotEmpty &&
            validDate &&
            model.canReturn);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10nOf(context).saleReturnIntro),
        for (final line in model.returnAvailability.where(
          (line) => _quantities.containsKey(line.productId),
        )) ...[
          const SizedBox(height: 16),
          Text(line.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(
            l10nOf(context).saleReturnAvailable(
              CatalogFormatters.formatQuantity(line.remainingUnits),
              CatalogFormatters.displayUnit(line.unit, l10nOf(context)),
            ),
          ),
          DakhlField(
            label: l10nOf(context).saleReturnQtyLabel(line.name),
            controller: _quantities[line.productId],
            enabled: !blocked,
            kind: DakhlFieldKind.quantity,
            onChanged: (_) => _edited(),
          ),
          Row(
            children: [
              Checkbox(
                value: _restock.contains(line.productId),
                onChanged: blocked || !line.tracked
                    ? null
                    : (value) {
                        if (value == true) {
                          _restock.add(line.productId);
                        } else {
                          _restock.remove(line.productId);
                        }
                        _edited();
                      },
              ),
              Expanded(
                child: Text(
                  line.tracked
                      ? l10nOf(context).saleReturnRestock
                      : l10nOf(context).saleReturnRestockUntracked,
                ),
              ),
            ],
          ),
          const Divider(),
        ],
        DakhlField(
          label: l10nOf(context).saleReturnDateLabel,
          controller: _date,
          enabled: !blocked,
          onChanged: (_) => _edited(),
          errorText: validDate ? null : l10nOf(context).saleReturnDateError,
        ),
        DakhlField(
          label: l10nOf(context).saleReturnReasonLabel,
          controller: _reason,
          enabled: !blocked,
          maxLines: 2,
          onChanged: (_) => _edited(),
        ),
        Semantics(
          liveRegion: true,
          child: DakhlStatus(
            message:
                previewError ??
                (quote == null
                    ? l10nOf(context).saleReturnEnterQtyPrompt
                    : l10nOf(context).saleReturnRefundAmount(
                        CatalogFormatters.formatPrice(quote.amount.toInt()),
                      )),
          ),
        ),
        Text(l10nOf(context).saleReturnDailyCashNote),
        Row(
          children: [
            Checkbox(
              key: const ValueKey('return-cash-confirmation'),
              value: _confirmed,
              onChanged: blocked || quote == null || previewError != null
                  ? null
                  : (value) => setState(() {
                      _confirmed = value ?? false;
                      _dirty = true;
                    }),
            ),
            Expanded(child: Text(l10nOf(context).saleReturnConfirmCheckbox)),
          ],
        ),
        if (_error != null)
          DakhlStatus(message: _error!, kind: DakhlStatusKind.error),
        if (model.operations == null)
          Text(l10nOf(context).saleReturnUnavailable),
        const SizedBox(height: 16),
        DakhlButton(
          label: model.pendingReturn
              ? l10nOf(context).saleReturnReverify
              : l10nOf(context).saleReturnSubmit,
          kind: DakhlButtonKind.primary,
          busy: _saving,
          onPressed: _saving || model.busy || !canSubmit ? null : _submit,
        ),
      ],
    );
  }

  @override
  void dispose() {
    widget.model.removeListener(_changed);
    for (final controller in _quantities.values) {
      controller.dispose();
    }
    _date.dispose();
    _reason.dispose();
    super.dispose();
  }
}
