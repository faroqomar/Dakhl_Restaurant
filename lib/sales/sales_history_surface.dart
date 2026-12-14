import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';

import '../l10n/l10n.dart';

import '../accounts/account_document.dart';
import '../catalog/catalog_formatters.dart';
import '../reports/reports_view_model.dart';
import '../reports/saved_report_pdf_viewer.dart';
import '../reports/sales_report.dart';
import '../ui/components.dart';
import '../ui/dialogs.dart';
import '../ui/theme.dart';
import 'sales_history_view_model.dart';
import 'sales_operations_view_model.dart';
import 'sale_return_dialog.dart';

/// Saved schema-11 history is read-only. Optional portable operations enable
/// eligible voids and source-reference-authorized returns through a durable owner.
class SalesHistorySurface extends StatefulWidget {
  const SalesHistorySurface({
    super.key,
    required this.document,
    this.operations,
    this.compareText,
    this.delivery,
    this.onNewSale,
    this.initialSaleId,
    this.onInitialSaleHandled,
  });
  final AccountDocument? document;
  final SalesOperationsViewModel? operations;
  final int Function(String, String)? compareText;
  final ReportDeliveryController? delivery;
  final VoidCallback? onNewSale;
  final String? initialSaleId;
  final ValueChanged<String>? onInitialSaleHandled;
  @override
  State<SalesHistorySurface> createState() => _SalesHistorySurfaceState();
}

class _SalesHistorySurfaceState extends State<SalesHistorySurface> {
  late SalesHistoryViewModel _model;
  late ReportDeliveryController _delivery;
  final _from = TextEditingController(),
      _to = TextEditingController(),
      _query = TextEditingController();
  String _status = '', _type = '';
  String? _error, _feedback;
  bool _exporting = false;
  AccountDocument? _preparedSource;
  String? _preparedKey;
  String? _openedInitialId;
  bool _initialScheduled = false;

  @override
  void initState() {
    super.initState();
    _bind();
    _queueInitialReceipt();
  }

  void _bind() {
    _model = SalesHistoryViewModel(
      document: widget.document,
      operations: widget.operations,
      compareText: widget.compareText,
    )..addListener(_changed);
    _delivery = widget.delivery ?? ReportDeliveryController();
  }

  @override
  void didUpdateWidget(SalesHistorySurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.operations != widget.operations ||
        oldWidget.compareText != widget.compareText ||
        oldWidget.delivery != widget.delivery) {
      _model.removeListener(_changed);
      _model.dispose();
      if (oldWidget.delivery == null) _delivery.dispose();
      _bind();
      _preparedKey = null;
      _preparedSource = null;
    } else {
      _model.updateDocument(widget.document);
    }
    if (widget.initialSaleId == null) _openedInitialId = null;
    _queueInitialReceipt();
  }

  void _changed() {
    if (mounted) {
      setState(() {});
      _queueInitialReceipt();
    }
  }

  void _queueInitialReceipt() {
    final id = widget.initialSaleId;
    if (!mounted ||
        id == null ||
        id == _openedInitialId ||
        _initialScheduled ||
        _model.document == null ||
        _model.busy ||
        (_model.pendingVoid || _model.pendingReturn)) {
      return;
    }
    _initialScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialScheduled = false;
      if (!mounted) return;
      final target = widget.initialSaleId;
      if (target == null ||
          target == _openedInitialId ||
          _model.document == null ||
          _model.busy ||
          (_model.pendingVoid || _model.pendingReturn)) {
        return;
      }
      _openedInitialId = target;
      final matches = (_model.document!.toJson()['sales']! as List)
          .cast<Map<String, Object?>>()
          .where((sale) => sale['id'] == target)
          .length;
      if (matches != 1) {
        setState(() => _error = l10nOf(context).saleHistoryNotFound);
        widget.onInitialSaleHandled?.call(target);
        return;
      }
      _receipt(target);
      widget.onInitialSaleHandled?.call(target);
    });
  }

  String _money(BigInt value) => CatalogFormatters.formatPrice(value.toInt());
  void _apply() {
    final result = _model.setFilter(
      SalesHistoryFilter(
        from: _from.text,
        to: _to.text,
        query: _query.text,
        status: _status,
        orderType: _type,
      ),
    );
    setState(
      () => _error = result is CapabilitySuccess<void>
          ? null
          : l10nOf(context).saleHistoryInvalidFilter,
    );
  }

  void _period(String kind) {
    final today = CatalogFormatters.today().toString();
    _from.text = kind == 'all'
        ? ''
        : kind == 'month'
        ? '${today.substring(0, 8)}01'
        : today;
    _to.text = kind == 'all' ? '' : today;
    if (kind == 'all') {
      _query.clear();
      _status = '';
      _type = '';
    }
    _apply();
  }

  Future<void> _deliver(
    String action, {
    bool history = false,
    StateSetter? dialogSetState,
  }) async {
    if (_exporting || _delivery.isBusy) return;
    final l10n = l10nOf(context);
    setState(() {
      _exporting = true;
      _feedback = null;
    });
    dialogSetState?.call(() {});
    try {
      final key = history
          ? 'history:${_model.filter.from}:${_model.filter.to}:${_model.filter.query}:${_model.filter.status}:${_model.filter.orderType}'
          : 'receipt:${_model.selected?['id']}';
      final keyed = '$key:${l10n.localeName}';
      final source = _model.document;
      if (_preparedKey != keyed ||
          !identical(_preparedSource, source) ||
          _delivery.bytes == null) {
        final report = history
            ? _model.filteredReport(l10n)
            : _model.receipt(l10n);
        final generated = await _delivery.generate(report);
        if (generated is! CapabilitySuccess<void>) {
          _feedback = l10n.saleHistoryPdfCreateFailed;
          return;
        }
        _preparedKey = keyed;
        _preparedSource = source;
      }
      if (!mounted) return;
      final CapabilityResult<void> result = switch (action) {
        'open' => await openSavedReportPdf(
          context,
          title: _delivery.report!.title,
          bytes: _delivery.bytes!,
        ),
        'print' => await _delivery.print(),
        'share' => await _delivery.share(),
        _ => await _delivery.save(),
      };
      _feedback = switch (result) {
        CapabilitySuccess() =>
          action == 'open'
              ? l10n.salePaidPdfOpened
              : action == 'print'
              ? l10n.salePaidSentToPrint
              : action == 'share'
              ? l10n.salePaidPdfShared
              : l10n.salePaidPdfSaved,
        CapabilityCancelled() => l10n.saleHistoryActionCancelled,
        CapabilityFailure() => l10n.saleHistoryDeliveryFailed,
      };
    } on Object {
      _feedback = l10n.saleHistoryDeliveryError;
    } finally {
      if (mounted) {
        setState(() => _exporting = false);
        dialogSetState?.call(() {});
      }
    }
  }

  Future<void> _receipt(String id) async {
    _model.select(id);
    if (_model.selected == null) return;
    _feedback = null;
    final next = await showDakhlDialog<String>(
      context: context,
      title: _model.selected!['status'] == 'void'
          ? l10nOf(context).saleHistoryVoidReceiptTitle
          : l10nOf(context).saleHistorySavedReceiptTitle,
      subtitle: '${_model.selected!['number']} · ${_model.selected!['date']}',
      body: _receiptBody(),
      actions: [
        StatefulBuilder(
          builder: (dialogContext, update) => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DakhlButton(
                label: l10nOf(context).salePaidPrint,
                onPressed: _exporting
                    ? null
                    : () => _deliver('print', dialogSetState: update),
              ),
              DakhlButton(
                label: l10nOf(context).actionOpenPdf,
                onPressed: _exporting
                    ? null
                    : () => _deliver('open', dialogSetState: update),
              ),
              DakhlButton(
                label: l10nOf(context).actionSavePdf,
                onPressed: _exporting
                    ? null
                    : () => _deliver('save', dialogSetState: update),
              ),
              DakhlButton(
                label: l10nOf(context).actionSharePdf,
                onPressed: _exporting
                    ? null
                    : () => _deliver('share', dialogSetState: update),
              ),
              if (_model.hasReturnable)
                DakhlButton(
                  label: l10nOf(context).saleHistoryReturnItemsButton,
                  onPressed: _exporting
                      ? null
                      : () => Navigator.of(dialogContext).pop('return'),
                ),
              if (_model.canVoid)
                DakhlButton(
                  label: l10nOf(context).saleHistoryVoidButton,
                  onPressed: _exporting
                      ? null
                      : () => Navigator.of(dialogContext).pop('void'),
                ),
              if (_feedback != null) Text(_feedback!),
            ],
          ),
        ),
      ],
      canDismiss: () async => !_exporting,
    );
    if (!mounted) return;
    if (next == 'return') await _returnSale();
    if (next == 'void') await _void();
  }

  Widget _receiptBody() {
    final report = _model.receipt(l10nOf(context));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          report.identity['name']!.isEmpty
              ? l10nOf(context).brandName
              : report.identity['name']!,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        if (report.identity['contact']!.isNotEmpty)
          Text(report.identity['contact']!, textAlign: TextAlign.center),
        for (final section in report.sections) ...[
          if (section.title.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Text(
                section.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          for (final row in section.rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: 12,
                    runSpacing: 4,
                    children: [for (final value in row) Text(value)],
                  ),
                  const Divider(),
                ],
              ),
            ),
        ],
        for (final refund in _model.selectedReturns) ...[
          const SizedBox(height: 12),
          Text(
            l10nOf(context).saleHistoryReturnDateLine('${refund['date']}'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          for (final line
              in (refund['lines']! as List).cast<Map<String, Object?>>())
            Text(
              l10nOf(context).salesReturnLineDetail(
                _savedLineName(line['productId']! as String),
                '${line['quantity']}',
                line['restock'] == true
                    ? l10nOf(context).saleHistoryRestocked
                    : l10nOf(context).saleHistoryNotRestocked,
              ),
            ),
        ],
        if (report.identity['footer']!.isNotEmpty)
          Text(report.identity['footer']!),
      ],
    );
  }

  String _savedLineName(String productId) =>
      (_model.selected?['lines'] as List? ?? const [])
          .cast<Map<String, Object?>>()
          .where((line) => line['productId'] == productId)
          .map((line) => line['name']! as String)
          .firstOrNull ??
      productId;

  Future<void> _returnSale() async {
    if (_model.hasReturnable) await showSaleReturnDialog(context, _model);
  }

  Future<void> _void() async {
    final sale = _model.selected;
    if (sale == null || !_model.canVoid) return;
    final reason = TextEditingController();
    String? error;
    bool saving = false;
    await showDakhlDialog<void>(
      context: context,
      title: l10nOf(context).saleHistoryVoidDialogTitle('${sale['number']}'),
      subtitle: l10nOf(context).saleHistoryVoidDialogSubtitle,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DakhlStatus(message: l10nOf(context).saleHistoryVoidWarning),
          DakhlField(
            label: l10nOf(context).saleHistoryVoidReasonLabel,
            controller: reason,
          ),
        ],
      ),
      actions: [
        StatefulBuilder(
          builder: (dialogContext, update) => Column(
            children: [
              if (error != null)
                Text(error!, style: const TextStyle(color: DakhlTokens.red)),
              DakhlButton(
                label: _model.pendingVoid
                    ? l10nOf(context).saleHistoryVoidReverify
                    : l10nOf(context).saleHistoryVoidConfirm,
                kind: DakhlButtonKind.primary,
                busy: saving,
                onPressed: saving
                    ? null
                    : () async {
                        update(() => saving = true);
                        final result = await _model.voidSale(reason.text);
                        if (!dialogContext.mounted) return;
                        update(() {
                          saving = false;
                          error = result is CapabilitySuccess<void>
                              ? null
                              : CatalogFormatters.errorMessage(
                                  result is CapabilityFailure
                                      ? result.code
                                      : 'unavailable',
                                  l10nOf(context),
                                );
                        });
                        if (result is CapabilitySuccess<void>) {
                          Navigator.of(dialogContext).pop();
                        }
                      },
              ),
            ],
          ),
        ),
      ],
      canDismiss: () async => !saving && !_model.pendingVoid,
    );
    reason.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final history = _model.history;
    if (history == null && _model.document != null) {
      return Center(
        child: DakhlEmptyState(
          title: l10nOf(context).saleHistorySortingUnavailable,
          message: l10nOf(context).saleHistorySortingMessage,
        ),
      );
    }
    if (history == null) {
      return Center(
        child: DakhlEmptyState(
          title: l10nOf(context).saleHistoryNoAccountsTitle,
          message: l10nOf(context).saleHistoryNoAccountsMessage,
        ),
      );
    }
    return SingleChildScrollView(
      padding: EdgeInsets.all(
        DakhlTokens.gutter(MediaQuery.sizeOf(context).width),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 8,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10nOf(context).saleHistoryBreadcrumb,
                    style: TextStyle(color: DakhlTokens.muted),
                  ),
                  Text(
                    l10nOf(context).saleHistoryTitle,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(l10nOf(context).saleHistorySubtitle),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  DakhlButton(
                    label: l10nOf(context).saleHistoryNewSale,
                    kind: DakhlButtonKind.primary,
                    onPressed: widget.onNewSale,
                  ),
                  DakhlButton(
                    label: l10nOf(context).actionExportViewPdf,
                    onPressed: _exporting || widget.compareText == null
                        ? null
                        : () => _deliver('save', history: true),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          DakhlPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    SizedBox(
                      width: 180,
                      child: DakhlField(
                        label: l10nOf(context).commonFromDate,
                        controller: _from,
                        compact: true,
                      ),
                    ),
                    SizedBox(
                      width: 180,
                      child: DakhlField(
                        label: l10nOf(context).commonToDate,
                        controller: _to,
                        compact: true,
                      ),
                    ),
                    SizedBox(
                      width: 260,
                      child: DakhlField(
                        label: l10nOf(context).saleHistoryQueryLabel,
                        controller: _query,
                        compact: true,
                      ),
                    ),
                    SizedBox(
                      width: 170,
                      child: DakhlSelect<String>(
                        label: l10nOf(context).saleHistoryColStatus,
                        value: _status,
                        compact: true,
                        items: [
                          DropdownMenuItem(
                            value: '',
                            child: Text(l10nOf(context).commonAll),
                          ),
                          DropdownMenuItem(
                            value: 'completed',
                            child: Text(
                              l10nOf(context).saleHistoryStatusCompleted,
                            ),
                          ),
                          DropdownMenuItem(
                            value: 'void',
                            child: Text(l10nOf(context).saleHistoryStatusVoid),
                          ),
                        ],
                        onChanged: (value) =>
                            setState(() => _status = value ?? ''),
                      ),
                    ),
                    SizedBox(
                      width: 170,
                      child: DakhlSelect<String>(
                        label: l10nOf(context).salesOrderType,
                        value: _type,
                        compact: true,
                        items: [
                          DropdownMenuItem(
                            value: '',
                            child: Text(l10nOf(context).commonAll),
                          ),
                          for (final type in _model.orderTypes)
                            DropdownMenuItem(
                              value: type,
                              child: Text(
                                l10nOf(context).displayOrderType(type),
                              ),
                            ),
                        ],
                        onChanged: (value) =>
                            setState(() => _type = value ?? ''),
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    DakhlButton(
                      label: l10nOf(context).actionApplyFilter,
                      kind: DakhlButtonKind.primary,
                      onPressed: _apply,
                    ),
                    DakhlButton(
                      label: l10nOf(context).saleHistoryPeriodToday,
                      onPressed: () => _period('today'),
                    ),
                    DakhlButton(
                      label: l10nOf(context).saleHistoryPeriodMonth,
                      onPressed: () => _period('month'),
                    ),
                    DakhlButton(
                      label: l10nOf(context).actionClearAll,
                      onPressed: () => _period('all'),
                    ),
                  ],
                ),
                if (_error != null) DakhlStatus(message: _error!),
                if (_feedback != null) DakhlStatus(message: _feedback!),
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  runSpacing: 8,
                  spacing: 20,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10nOf(context).saleHistoryNetMovementTitle),
                        Text(
                          l10nOf(context)
                              .salesAmountIqd(_money(history.netMovement)),
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(l10nOf(context).saleHistoryNetMovementNote),
                      ],
                    ),
                    DakhlBadge(
                      l10nOf(context)
                          .salesHistoryCompletedCount(history.completedCount),
                    ),
                    DakhlBadge(
                      l10nOf(context).salesHistoryVoidCount(history.voidCount),
                    ),
                    DakhlBadge(
                      l10nOf(context)
                          .saleHistoryRefundedBadge(_money(history.refunded)),
                    ),
                  ],
                ),
                if (history.returns.isNotEmpty) ...[
                  const Divider(),
                  Text(l10nOf(context).saleHistoryReturnsSection),
                  for (final record in history.returns)
                    Material(
                      type: MaterialType.transparency,
                      child: ListTile(
                        onTap: () => _receipt(record['saleId']! as String),
                        title: Text('${record['date']} · ${record['reason']}'),
                        trailing: Text(
                          l10nOf(context).salesAmountIqd(
                            CatalogFormatters.formatPrice(
                              record['amount']! as int,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
                const Divider(),
                if (_model.rows.isEmpty)
                  DakhlEmptyState(
                    title: l10nOf(context).saleHistoryEmptyTitle,
                    message: l10nOf(context).saleHistoryEmptyMessage,
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) =>
                        constraints.maxWidth < 700
                        ? Column(
                            children: [
                              for (final row in _model.rows)
                                Card(
                                  child: ListTile(
                                    title: Text(
                                      '${row.snapshot['number']} · ${row.snapshot['date']}',
                                    ),
                                    subtitle: Text(
                                      l10nOf(context)
                                          .salesHistoryTotalWithState(
                                            _money(row.total),
                                            _model.stateLabel(
                                              row.snapshot,
                                              l10nOf(context),
                                            ),
                                          ),
                                    ),
                                    trailing: DakhlButton(
                                      label: l10nOf(context)
                                          .saleHistoryViewReceipt,
                                      onPressed: () => _receipt(
                                        row.snapshot['id']! as String,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          )
                        : SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: DataTable(
                              columns: [
                                DataColumn(
                                  label: Text(
                                    l10nOf(context).saleHistoryColReceipt,
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    l10nOf(context).saleHistoryColDate,
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    l10nOf(context).saleHistoryColItems,
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    l10nOf(context).saleHistoryColTotal,
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    l10nOf(context).saleHistoryColStatus,
                                  ),
                                ),
                                DataColumn(
                                  label: Text(
                                    l10nOf(context).saleHistoryColAction,
                                  ),
                                ),
                              ],
                              rows: [
                                for (final row in _model.rows)
                                  DataRow(
                                    cells: [
                                      DataCell(
                                        Text(row.snapshot['number']! as String),
                                      ),
                                      DataCell(
                                        Text(
                                          '${row.snapshot['date']} · ${l10nOf(context).displayOrderType('${row.snapshot['orderType']}')}',
                                        ),
                                      ),
                                      DataCell(
                                        Text(
                                          '${(row.snapshot['lines']! as List).length}',
                                        ),
                                      ),
                                      DataCell(Text(_money(row.total))),
                                      DataCell(
                                        DakhlBadge(
                                          _model.stateLabel(
                                            row.snapshot,
                                            l10nOf(context),
                                          ),
                                        ),
                                      ),
                                      DataCell(
                                        DakhlButton(
                                          label: l10nOf(context)
                                              .saleHistoryViewReceipt,
                                          onPressed: () => _receipt(
                                            row.snapshot['id']! as String,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                  ),
                if (_model.pageCount > 1)
                  Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      DakhlButton(
                        label: l10nOf(context).actionPrevious,
                        onPressed: _model.page <= 1
                            ? null
                            : () => _model.setPage(_model.page - 1),
                      ),
                      Text('${_model.page} / ${_model.pageCount}'),
                      DakhlButton(
                        label: l10nOf(context).actionNext,
                        onPressed: _model.page >= _model.pageCount
                            ? null
                            : () => _model.setPage(_model.page + 1),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _model.removeListener(_changed);
    _model.dispose();
    if (widget.delivery == null) _delivery.dispose();
    _from.dispose();
    _to.dispose();
    _query.dispose();
    super.dispose();
  }
}
