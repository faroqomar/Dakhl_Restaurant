import 'package:flutter/material.dart';
import 'package:madar_application/madar_application.dart';
import 'package:madar_domain/madar_domain.dart' hide PaidSpendingStatement;

import '../accounts/account_document.dart';
import '../catalog/catalog_formatters.dart';
import '../l10n/l10n.dart';
import '../reports/restaurant_report.dart';
import '../reports/reports_view_model.dart';
import '../ui/dakhl_ui.dart';
import 'daily_cash_controller.dart';
import 'daily_cash_queries.dart';
import 'expense_editor.dart';
import 'daily_register_editor.dart';
import 'cash_adjustment_editor.dart';
import 'daily_transfer_editor.dart';
import 'daily_transfer_editor_controller.dart';
import 'expense_editor_controller.dart';

/// Localized [PaymentNoteLabels] for derived supplier-payment rows.
PaymentNoteLabels paymentNoteLabels(AppLocalizations l10n) => PaymentNoteLabels(
  defaultSupplier: l10n.dailyDefaultSupplierName,
  debt: l10n.dailyPaymentNoteDebt,
  invoice: l10n.dailyPaymentNoteInvoice,
  invoiceDebt: l10n.dailyPaymentNoteInvoiceDebt,
  line: l10n.dailyPaymentNoteLine,
);

/// Approved daily/cash reference content backed by saved account records.
/// Standalone external cash adjustments still require their accepted mapping;
/// derived expense/payment movements are never editable as separate records.
class DailyCashSurface extends StatefulWidget {
  const DailyCashSurface({
    super.key,
    required this.document,
    this.controller,
    this.cash = false,
    this.initialDate,
    this.onReview,
    this.onCategories,
    this.reportComposer,
    this.delivery,
    this.readAccount,
    this.onChickenEdit,
    this.onAddCategory,
    this.onPayments,
    this.onOpenPayment,
    this.onRegisterEdit,
    this.onDateCorrection,
    this.compareText,
  });
  final AccountDocument document;
  final int Function(String, String)? compareText;
  final AccountDocument Function()? readAccount;
  final Future<void> Function(String)? onChickenEdit;
  final Future<String?> Function()? onAddCategory;
  final VoidCallback? onPayments;
  final ValueChanged<String>? onOpenPayment;
  final Future<void> Function(DailyRegisterField, String)? onRegisterEdit;
  final Future<void> Function(String)? onDateCorrection;
  final DailyCashController? controller;
  final bool cash;
  final String? initialDate;
  final ValueChanged<String>? onReview;
  final VoidCallback? onCategories;
  final RestaurantReportComposer? reportComposer;
  final ReportDeliveryController? delivery;
  @override
  State<DailyCashSurface> createState() => _DailyCashSurfaceState();
}

class _DailyCashSurfaceState extends State<DailyCashSurface> {
  late String _date =
      widget.initialDate ?? CatalogFormatters.today().toString();
  String _from = '', _to = '', _type = '';
  int _page = 0;
  static const _pageSize = 25;
  AppLocalizations get _l10n => l10nOf(context);
  DailyCashQueries get _queries => DailyCashQueries(
    widget.controller?.spending.account ??
        widget.readAccount?.call() ??
        widget.document,
    labels: paymentNoteLabels(_l10n),
  );
  String _money(BigInt? amount) => amount == null
      ? '—'
      : _l10n.accountingAmountIqd(
          CatalogFormatters.formatPrice(amount.toInt()),
        );
  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(_changed);
  }

  @override
  void didUpdateWidget(DailyCashSurface old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      old.controller?.removeListener(_changed);
      widget.controller?.addListener(_changed);
    }
    if (old.cash != widget.cash) _page = 0;
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_changed);
    super.dispose();
  }

  void _shift(int days) {
    final date = DateTime.parse(_date).add(Duration(days: days));
    if (date.year < 1000 || date.year > 9999) return;
    _select(
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
    );
  }

  void _select(String date) {
    widget.controller?.selectDate(date);
    setState(() => _date = date);
  }

  Future<void> _pickDate() async {
    final result = await showDatePicker(
      context: context,
      initialDate: DateTime.parse(_date),
      firstDate: DateTime(1000),
      lastDate: DateTime(9999, 12, 31),
    );
    if (result != null && mounted) {
      _select(
        '${result.year.toString().padLeft(4, '0')}-${result.month.toString().padLeft(2, '0')}-${result.day.toString().padLeft(2, '0')}',
      );
    }
  }

  Future<void> _pdf() async {
    final composer = widget.reportComposer, delivery = widget.delivery;
    if (composer == null || delivery == null) return;
    try {
      final report = widget.cash ? composer.cash() : composer.daily(_date);
      final result = await delivery.generate(report);
      if (!mounted) return;
      if (result is CapabilitySuccess<void>) {
        final saved = await delivery.save();
        if (mounted && saved is CapabilityFailure<void>) {
          showDakhlToast(context, _l10n.dailyReportExportRetryToast);
        }
      } else {
        showDakhlToast(context, _l10n.dailyReportPrepareFailedToast);
      }
    } on Object {
      if (mounted) {
        showDakhlToast(context, _l10n.dailyReportCollationFailedToast);
      }
    }
  }

  void _openPayment(Map<String, Object?> row) {
    final id = row['id'];
    final account =
        widget.controller?.spending.account ??
        widget.readAccount?.call() ??
        widget.document;
    final matches = (account.toJson()['payments']! as List).where(
      (item) => (item as Map)['id'] == id,
    );
    if (id is! String || matches.length != 1) {
      showDakhlToast(context, _l10n.dailyPaymentNotFoundToast);
      return;
    }
    if (widget.onOpenPayment != null) {
      widget.onOpenPayment!(id);
    } else {
      widget.onPayments?.call();
    }
  }

  Future<void> _editExpense([Map<String, Object?>? row]) async {
    if (row?['kind'] == 'supplier-payment') {
      _openPayment(row!);
      return;
    }
    final controller = widget.controller;
    if (controller == null || !controller.postingEnabled) return;
    await showExpenseEditor(
      context,
      controller: ExpenseEditorController(
        spending: controller.spending,
        date: _date,
        expense: row,
      ),
      onAddCategory: widget.onAddCategory,
    );
    _changed();
  }

  Future<void> _cashAdjustment([Map<String, Object?>? row]) async {
    await showCashAdjustmentEditor(
      context,
      model: widget.controller?.spending,
      source: row,
    );
    _changed();
  }

  Future<void> _transfer([Map<String, Object?>? transfer]) async {
    final controller = widget.controller;
    if (controller == null || !controller.postingEnabled) return;
    controller.selectDate(_date);
    await showDailyTransferEditor(
      context,
      controller: DailyTransferEditorController(
        spending: controller.spending,
        date: _date,
        transfer: transfer,
      ),
    );
    _changed();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, layout) {
      final l10n = l10nOf(context);
      final day = _queries.day(_date);
      final expenses = _queries.expenses(_date);
      final document =
          widget.controller?.spending.account ??
          widget.readAccount?.call() ??
          widget.document;
      final categories = (document.toJson()['categories'] as List)
          .cast<Map<String, Object?>>();
      String category(Object? id) => l10n.displayCategoryName(
        id as String?,
        categories.where((c) => c['id'] == id).firstOrNull?['name'] as String?,
      );
      BigInt amount(Object? value) => BigInt.from(value as int? ?? 0);
      final dailyExpenses = expenses
          .where(
            (row) =>
                amount(
                  (row['funding'] as Map?)?['dailyAmount'] ?? row['amount'],
                ) >
                BigInt.zero,
          )
          .toList();
      final cashExpenses = expenses
          .where(
            (row) =>
                amount((row['funding'] as Map?)?['cashAmount']) > BigInt.zero,
          )
          .toList();
      final cashTotal = cashExpenses.fold(
        BigInt.zero,
        (sum, row) => sum + amount((row['funding'] as Map)['cashAmount']),
      );
      var ordered = <Map<String, Object?>>[];
      bool orderingUnavailable = false;
      if (widget.cash) {
        try {
          ordered = _queries.orderedCashMovements(widget.compareText);
        } on Object {
          orderingUnavailable = true;
        }
      }
      final balances = <(String, String), BigInt>{};
      var running = BigInt.zero;
      for (final row in ordered.reversed) {
        final delta =
            amount(row['amount']) *
            BigInt.from(row['type'] == 'withdrawal' ? -1 : 1);
        running = ExactMath.binary64IntegerSum([running, delta]);
        balances[(row['kind']! as String, row['id']! as String)] = running;
      }
      final movements = ordered
          .where(
            (row) =>
                (_from.isEmpty ||
                    (row['date'] as String).compareTo(_from) >= 0) &&
                (_to.isEmpty || (row['date'] as String).compareTo(_to) <= 0) &&
                (_type.isEmpty || row['type'] == _type),
          )
          .toList();
      final pageCount =
          ((widget.cash ? movements.length : dailyExpenses.length) / _pageSize)
              .ceil()
              .clamp(1, 1 << 30);
      final page = _page.clamp(0, pageCount - 1);
      final savedDay = (document.toJson()['days'] as Map)[_date] as Map?;
      Widget metric(String label, BigInt? value) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          Text(_money(value), style: Theme.of(context).textTheme.titleLarge),
        ],
      );
      Widget expensesPanel(
        List<Map<String, Object?>> rows,
        String title, {
        bool cashShare = false,
      }) => DakhlPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const Divider(),
            if (rows.isEmpty) Text(l10n.dailyNoExpensesForDay),
            for (final row in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    Text(category(row['categoryId'])),
                    Text(
                      _money(
                        amount(
                          (row['funding'] as Map?)?[cashShare
                                  ? 'cashAmount'
                                  : 'dailyAmount'] ??
                              row['amount'],
                        ),
                      ),
                    ),
                    Text(row['note'] as String? ?? ''),
                    IconButton(
                      tooltip: l10n.dailyEditExpenseTooltip,
                      onPressed: row['kind'] == 'supplier-payment'
                          ? (widget.onOpenPayment == null &&
                                    widget.onPayments == null
                                ? null
                                : () => _openPayment(row))
                          : widget.controller?.postingEnabled == true
                          ? () => _editExpense(row)
                          : null,
                      icon: const Icon(Icons.edit_outlined),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
      final primary = expensesPanel(
        dailyExpenses.skip(page * _pageSize).take(_pageSize).toList(),
        l10n.dailyDailyExpensesPanelTitle,
      );
      final secondary = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          expensesPanel(
            cashExpenses,
            l10n.dailyCashboxExpensesPanelTitle,
            cashShare: true,
          ),
          const SizedBox(height: 16),
          DakhlPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                metric(l10n.dailyCashboxExpensesTotalMetric, cashTotal),
                const Divider(),
                metric(l10n.dailyRemainingCashMetric, day.remaining),
                OutlinedButton(
                  onPressed: widget.onRegisterEdit == null
                      ? null
                      : () => widget.onRegisterEdit!(
                          DailyRegisterField.remaining,
                          _date,
                        ),
                  child: Text(l10n.dailyRecordRemainingButton),
                ),
                Text(l10n.dailyTransferRemainingNote),
                FilledButton(
                  onPressed: widget.controller?.postingEnabled == true
                      ? _transfer
                      : null,
                  child: Text(l10n.dailyTransferToCashboxButton),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          DakhlPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.dailyChickenTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(l10n.dailyChickenSubtitle),
                Text(
                  l10n.dailyChickenUsed('${savedDay?['chickenUsed'] ?? '—'}'),
                ),
                Text(
                  l10n.dailyChickenLeft('${savedDay?['chickenLeft'] ?? '—'}'),
                ),
                if (widget.onChickenEdit != null)
                  OutlinedButton(
                    onPressed: () async {
                      await widget.onChickenEdit!(_date);
                      _changed();
                    },
                    child: Text(l10n.dailyChickenEditButton),
                  ),
              ],
            ),
          ),
        ],
      );
      return SingleChildScrollView(
        padding: EdgeInsets.all(DakhlTokens.gutter(layout.maxWidth)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 16,
              runSpacing: 12,
              children: [
                Text(
                  widget.cash ? l10n.dailyCashTitle : l10n.dailyExpensesTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (!widget.cash) ...[
                      IconButton(
                        tooltip: l10n.dailyPrevDayTooltip,
                        onPressed: () => _shift(-1),
                        icon: const Icon(Icons.chevron_left),
                      ),
                      OutlinedButton(onPressed: _pickDate, child: Text(_date)),
                      OutlinedButton(
                        onPressed: widget.onDateCorrection == null
                            ? null
                            : () => widget.onDateCorrection!(_date),
                        child: Text(l10n.dailyFixDateButton),
                      ),
                      IconButton(
                        tooltip: l10n.dailyNextDayTooltip,
                        onPressed: () => _shift(1),
                        icon: const Icon(Icons.chevron_right),
                      ),
                      OutlinedButton(
                        onPressed: widget.onReview == null
                            ? null
                            : () => widget.onReview!(_date),
                        child: Text(l10n.dailyReviewDayButton),
                      ),
                    ],
                    OutlinedButton(
                      onPressed:
                          widget.reportComposer != null &&
                              widget.delivery != null
                          ? _pdf
                          : null,
                      child: Text(l10n.actionExportPdf),
                    ),
                    if (widget.cash)
                      FilledButton.icon(
                        onPressed: () => _cashAdjustment(),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.dailyCashDirectButton),
                      ),
                    if (!widget.cash)
                      FilledButton.icon(
                        onPressed: widget.controller?.postingEnabled == true
                            ? () => _editExpense()
                            : null,
                        icon: const Icon(Icons.add),
                        label: Text(l10n.dailyAddExpenseButton),
                      ),
                    if (widget.onCategories != null)
                      OutlinedButton(
                        onPressed: widget.onCategories,
                        child: Text(l10n.dailyCategoriesButton),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (widget.cash) ...[
              Text(
                l10n.dailyCashBalanceHeading(_money(_queries.cashBalance)),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(l10n.dailyCashExternalMappingNote),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: 180,
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: l10n.dailyCashFromDateLabel,
                      ),
                      onChanged: (value) {
                        try {
                          if (value.isNotEmpty) {
                            DateOnly.parse(
                              value,
                              minimumYear: 1000,
                              maximumYear: 9999,
                            );
                          }
                          setState(() {
                            _from = value;
                            _page = 0;
                          });
                        } on Object {
                          /* Retain last valid filter. */
                        }
                      },
                    ),
                  ),
                  SizedBox(
                    width: 180,
                    child: TextFormField(
                      decoration: InputDecoration(
                        labelText: l10n.dailyCashToDateLabel,
                      ),
                      onChanged: (value) {
                        try {
                          if (value.isNotEmpty) {
                            DateOnly.parse(
                              value,
                              minimumYear: 1000,
                              maximumYear: 9999,
                            );
                          }
                          setState(() {
                            _to = value;
                            _page = 0;
                          });
                        } on Object {
                          /* Retain last valid filter. */
                        }
                      },
                    ),
                  ),
                  DropdownButton<String>(
                    value: _type,
                    items: [
                      DropdownMenuItem(value: '', child: Text(l10n.commonAll)),
                      DropdownMenuItem(
                        value: 'deposit',
                        child: Text(l10n.dailyCashTypeDeposit),
                      ),
                      DropdownMenuItem(
                        value: 'withdrawal',
                        child: Text(l10n.dailyCashTypeWithdrawal),
                      ),
                    ],
                    onChanged: (value) => setState(() {
                      _type = value ?? '';
                      _page = 0;
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DakhlPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (orderingUnavailable)
                      DakhlStatus(message: l10n.dailyCashOrderingUnavailable),
                    if (!orderingUnavailable && movements.isEmpty)
                      Text(l10n.dailyCashNoMovements),
                    for (final row
                        in movements.skip(page * _pageSize).take(_pageSize))
                      ListTile(
                        title: Text(
                          l10n.dailyCashMovementTitle(
                            row['type'] == 'deposit'
                                ? l10n.dailyCashTypeDeposit
                                : l10n.dailyCashTypeWithdrawal,
                            _money(amount(row['amount'])),
                          ),
                        ),
                        subtitle: Text(
                          '${row['date']} · ${row['note'] ?? ''}\n${l10n.dailyCashBalanceAfter(_money(balances[(row['kind']! as String, row['id']! as String)]))}',
                        ),
                        trailing: row['kind'] == 'transfer'
                            ? IconButton(
                                tooltip: l10n.dailyCashEditTransferTooltip,
                                onPressed: widget.controller == null
                                    ? null
                                    : () {
                                        final original =
                                            (document.toJson()['transfers']
                                                    as List)
                                                .cast<Map<String, Object?>>()
                                                .where(
                                                  (e) => e['id'] == row['id'],
                                                )
                                                .firstOrNull;
                                        if (original != null) {
                                          _transfer(original);
                                        }
                                      },
                                icon: const Icon(Icons.edit_outlined),
                              )
                            : row['kind'] == 'cash'
                            ? IconButton(
                                tooltip: l10n.dailyCashEditMovementTooltip,
                                onPressed: () => _cashAdjustment(row),
                                icon: const Icon(Icons.edit_outlined),
                              )
                            : row['kind'] == 'supplier-payment'
                            ? IconButton(
                                tooltip: l10n.dailyCashOpenPaymentTooltip,
                                onPressed:
                                    widget.onOpenPayment == null &&
                                        widget.onPayments == null
                                    ? null
                                    : () => _openPayment(row),
                                icon: const Icon(Icons.open_in_new),
                              )
                            : row['kind'] == 'expense'
                            ? IconButton(
                                tooltip: l10n.dailyCashOpenExpenseTooltip,
                                onPressed: widget.controller == null
                                    ? null
                                    : () {
                                        final original = _queries
                                            .expenses(row['date']! as String)
                                            .where((e) => e['id'] == row['id'])
                                            .firstOrNull;
                                        if (original != null) {
                                          _select(row['date']! as String);
                                          _editExpense(original);
                                        }
                                      },
                                icon: const Icon(Icons.open_in_new),
                              )
                            : null,
                      ),
                  ],
                ),
              ),
            ] else ...[
              Text(l10n.dailyNetSalesLine(_money(day.netSales))),
              const SizedBox(height: 16),
              Wrap(
                spacing: 32,
                runSpacing: 12,
                children: [
                  metric(l10n.dailyMetricDailySpent, day.dailySpent),
                  metric(l10n.dailyMetricTotalBalance, day.recordedBalance),
                  metric(l10n.dailyMetricExpensesTotal, day.total),
                ],
              ),
              Wrap(
                spacing: 12,
                children: [
                  OutlinedButton(
                    onPressed: widget.onRegisterEdit == null
                        ? null
                        : () => widget.onRegisterEdit!(
                            DailyRegisterField.balance,
                            _date,
                          ),
                    child: Text(l10n.dailyEditTotalBalanceButton),
                  ),
                  OutlinedButton(
                    onPressed: widget.onRegisterEdit == null
                        ? null
                        : () => widget.onRegisterEdit!(
                            DailyRegisterField.total,
                            _date,
                          ),
                    child: Text(l10n.dailyEditExpensesTotalButton),
                  ),
                ],
              ),
              const Divider(height: 40),
              if (layout.maxWidth >= 1000)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: primary),
                    const SizedBox(width: 20),
                    Expanded(child: secondary),
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [primary, const SizedBox(height: 16), secondary],
                ),
            ],
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                IconButton(
                  tooltip: l10n.commonPreviousPage,
                  onPressed: page > 0
                      ? () => setState(() => _page = page - 1)
                      : null,
                  icon: const Icon(Icons.chevron_left),
                ),
                Text('${page + 1} / $pageCount'),
                IconButton(
                  tooltip: l10n.commonNextPage,
                  onPressed: page + 1 < pageCount
                      ? () => setState(() => _page = page + 1)
                      : null,
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
