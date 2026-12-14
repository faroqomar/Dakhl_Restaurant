import 'package:madar_domain/madar_domain.dart';

import '../accounts/account_document.dart';
import '../l10n/l10n.dart';
import '../accounting/daily_cash_queries.dart';
import '../accounting/payment_note_labels_l10n.dart';
import '../parties/supplier_ledger.dart';
import 'sales_report.dart';

enum RestaurantReportKind {
  daily,
  invoice,
  sale,
  sales,
  statement,
  cash,
  payment,
}

/// Immutable report content composed from a single validated saved snapshot.
/// Native delivery can retry this content without posting another transaction.
final class RestaurantReport {
  RestaurantReport({
    required this.kind,
    required this.title,
    required this.reference,
    required this.period,
    required this.filename,
    required Map<String, String> identity,
    required Iterable<ReportSection> sections,
    this.languageCode = 'ar',
  }) : identity = Map.unmodifiable(identity),
       sections = List.unmodifiable(sections);
  final RestaurantReportKind kind;
  final String title, reference, period, filename;

  /// Language the immutable content was composed in; PDF rendering uses it to
  /// choose direction and fonts. Defaults to Arabic for existing composers.
  final String languageCode;
  bool get isRtl => languageCode == 'ar';
  final Map<String, String> identity;
  final List<ReportSection> sections;
}

final class ReportSection {
  ReportSection(
    this.title,
    Iterable<String> headers,
    Iterable<Iterable<String>> rows,
  ) : headers = List.unmodifiable(headers),
      rows = List.unmodifiable(rows.map((r) => List<String>.unmodifiable(r)));
  final String title;
  final List<String> headers;
  final List<List<String>> rows;
}

/// Restaurant-only document composition. Shared arithmetic and paid-spending
/// queries remain in Madar. The comparator must use the reviewed locale profile;
/// there is deliberately no lexical or ambient-locale substitute.
/// [l10n] selects the display language of labels only; stored record values
/// (names, notes, numbers) are copied unchanged. Defaults to Arabic.
final class RestaurantReportComposer {
  RestaurantReportComposer(
    AccountDocument document, {
    required int Function(String, String) compareText,
    AppLocalizations? l10n,
  }) : this._(document, compareText, l10n ?? AppLocalizationsAr());
  RestaurantReportComposer._(
    this.document,
    this.compareText,
    AppLocalizations l10n,
  ) : _l = l10n,
      _state = document.toJson(),
      _cash = DailyCashQueries(document, labels: paymentNoteLabels(l10n)),
      _ledger = SupplierLedgerQueries(document, compareText: compareText);
  final AccountDocument document;
  final int Function(String, String) compareText;
  final AppLocalizations _l;
  final Map<String, Object?> _state;
  final DailyCashQueries _cash;
  final SupplierLedgerQueries _ledger;
  static final _bound = BigInt.from(1000000000000);
  static final _policy = CommercePolicy(
    quantityScale: 3,
    maximumQuantityUnits: _bound,
    maximumMoney: _bound,
    maximumSafeInteger: BigInt.parse('9007199254740991'),
    rounding: DecimalRounding.halfTowardPositiveInfinity,
  );
  List<Map<String, Object?>> _rows(String key) =>
      (_state[key]! as List).cast<Map<String, Object?>>();
  Map<String, Object?> _find(String key, String id) => _rows(key).firstWhere(
    (r) => r['id'] == id,
    orElse: () => throw const FormatException('Saved report record not found.'),
  );
  String _text(Object? value) => value?.toString() ?? '—';
  BigInt _n(Object? value) => BigInt.from(value! as int);
  BigInt _sum(Iterable<BigInt> values) => ExactMath.binary64IntegerSum(values);
  String _category(Object? id) => _l.displayCategoryName(
    id as String?,
    document.categories
        .where((c) => c['id'] == id)
        .map((c) => c['name']! as String)
        .firstOrNull,
  );
  String _orderType(Object? stored) =>
      stored is String ? _l.displayOrderType(stored) : _text(stored);
  String _status(Object? status) =>
      status == 'void' ? _l.reportSaleStatusVoid : _l.reportSaleStatusCompleted;
  String _movement(Object? type) =>
      type == 'deposit' ? _l.dailyCashTypeDeposit : _l.dailyCashTypeWithdrawal;
  Map<String, Object?> _funding(Map<String, Object?> row) =>
      row['funding'] as Map<String, Object?>? ??
      {'source': 'daily', 'dailyAmount': row['amount'], 'cashAmount': 0};
  String _fundingText(Map<String, Object?> row) {
    final f = _funding(row);
    return switch (f['source']) {
      'daily' => _l.reportFundingDaily,
      'cash' => _l.reportFundingCash,
      _ => _l.reportFundingShared('${f['dailyAmount']}', '${f['cashAmount']}'),
    };
  }

  void _range(String from, String to) {
    for (final date in [from, to]) {
      if (date.isNotEmpty) {
        DateOnly.parse(date, minimumYear: 1000, maximumYear: 9999);
      }
    }
    if (from.isNotEmpty && to.isNotEmpty && from.compareTo(to) > 0) {
      throw const FormatException('Reversed report period.');
    }
  }

  bool _within(Map<String, Object?> row, String from, String to) {
    final date = row['date']! as String;
    return (from.isEmpty || date.compareTo(from) >= 0) &&
        (to.isEmpty || date.compareTo(to) <= 0);
  }

  List<Map<String, Object?>> _sorted(
    Iterable<Map<String, Object?>> rows,
    List<String> keys,
  ) {
    final indexed = rows.indexed.toList();
    indexed.sort((a, b) {
      for (final key in keys) {
        final result = compareText(a.$2[key]! as String, b.$2[key]! as String);
        if (result != 0) return result;
      }
      return a.$1.compareTo(b.$1);
    });
    return indexed.map((r) => r.$2).toList();
  }

  String _safe(String value) => value
      .replaceAll(RegExp(r'[\x00-\x1f\x7f<>:"/\\|?*]'), '-')
      .split('')
      .take(90)
      .join();
  RestaurantReport _report(
    RestaurantReportKind kind,
    String title,
    String reference,
    String period,
    List<ReportSection> sections,
  ) => RestaurantReport(
    kind: kind,
    title: title,
    reference: reference,
    period: period,
    filename: 'Dakhl-${kind.name}-${_safe(reference)}.pdf',
    identity: document.preferences.restaurant,
    sections: sections,
    languageCode: _l.localeName,
  );
  ReportSection _facts(Iterable<(String, Object?)> rows) => ReportSection('', [
    _l.reportFactHeaderItem,
    _l.reportFactHeaderValue,
  ], rows.map((r) => [r.$1, _text(r.$2)]));
  BigInt _line(
    Map<String, Object?> row, {
    String quantity = 'quantity',
    String price = 'price',
  }) => CommerceCalculations.lineTotal(
    QuantityPrice(
      quantityUnits: ExactDecimal.parse(
        '${row[quantity] ?? 0}',
        scale: 3,
        maxAbsUnits: _bound,
        signed: false,
        positive: false,
      ).units,
      price: _n(row[price] ?? 0),
    ),
    policy: _policy,
  );
  BigInt _saleSubtotal(Map<String, Object?> sale) =>
      _sum((sale['lines']! as List).cast<Map<String, Object?>>().map(_line));
  BigInt _saleTotal(Map<String, Object?> sale) =>
      CommerceCalculations.saleQuote(
        (sale['lines']! as List).cast<Map<String, Object?>>().map(_line),
        discount: _n(sale['discount']),
        policy: _policy,
      ).net;
  BigInt _invoiceLine(Map<String, Object?> line) =>
      line.containsKey('quantityCartons')
      ? CommerceCalculations.independentUnitLineTotal([
          QuantityPrice(
            quantityUnits: ExactDecimal.parse(
              '${line['quantityCartons']}',
              scale: 3,
              maxAbsUnits: _bound,
              signed: false,
              positive: false,
            ).units,
            price: _n(line['priceCarton']),
          ),
          QuantityPrice(
            quantityUnits: ExactDecimal.parse(
              '${line['quantityPieces']}',
              scale: 3,
              maxAbsUnits: _bound,
              signed: false,
              positive: false,
            ).units,
            price: _n(line['pricePiece']),
          ),
        ], policy: _policy)
      : _line(line);

  RestaurantReport daily(String date) {
    _range(date, date);
    if (!document.days.containsKey(date) &&
        !_rows('payments').any((p) => p['date'] == date)) {
      throw const FormatException('No saved daily accounting record.');
    }
    final day = _cash.day(date),
        raw = document.days[date] as Map<String, Object?>? ?? {};
    final expenseRows = _cash.expenses(date);
    final movements = _sorted(
      _cash.cashMovements.where((m) => m['date'] == date),
      ['createdAt', 'id'],
    );
    ReportSection expenses(String source, String title) {
      final field = source == 'daily' ? 'dailyAmount' : 'cashAmount';
      final selected = expenseRows
          .where((e) => _n(_funding(e)[field]) > BigInt.zero)
          .toList();
      return ReportSection(
        title,
        [
          _l.reportDailyColCategory,
          _l.reportDailyColAmount,
          _l.reportDailyColSource,
          _l.reportDailyColNotes,
        ],
        [
          for (final e in selected)
            [
              _category(e['categoryId']),
              _text(_funding(e)[field]),
              _fundingText(e),
              _text(e['note']),
            ],
          [
            _l.reportDailyColTotal,
            _text(_sum(selected.map((e) => _n(_funding(e)[field])))),
            '',
            '',
          ],
        ],
      );
    }

    final closing = _sum(
      _cash.cashMovements
          .where((m) => (m['date']! as String).compareTo(date) <= 0)
          .map(
            (m) =>
                m['type'] == 'withdrawal' ? -_n(m['amount']) : _n(m['amount']),
          ),
    );
    return _report(
      RestaurantReportKind.daily,
      _l.reportDailyTitle,
      date,
      date,
      [
        _facts([
          (_l.reportDailyTotalExpenses, day.total),
          (
            _l.reportDailyRecordedBalance,
            day.recordedBalance ?? _l.commonNotRecorded,
          ),
          (_l.reportDailyRemainingCash, day.remaining ?? _l.commonNotRecorded),
          (_l.reportDailyFromDaily, day.dailySpent),
          (_l.reportDailyTransferredToCashbox, day.transferred),
          (_l.reportDailyChickenUsed, raw['chickenUsed'] ?? 0),
          (_l.reportDailyChickenLeft, raw['chickenLeft'] ?? 0),
        ]),
        expenses('daily', _l.reportDailyExpensesSection),
        expenses('cash', _l.reportDailyCashExpensesSection),
        ReportSection(
          _l.reportDailyCashMovementsSection,
          [
            _l.reportDailyColMovement,
            _l.reportDailyColAmount,
            _l.reportDailyColDetails,
          ],
          [
            for (final m in movements)
              [_movement(m['type']), _text(m['amount']), _text(m['note'])],
          ],
        ),
        _facts([(_l.reportDailyClosingCashbox, closing)]),
      ],
    );
  }

  RestaurantReport invoice(String id) {
    final invoice = _find('invoices', id),
        supplier = _find('suppliers', invoice['supplierId']! as String);
    final payments = _sorted(
      _rows('payments').where((p) => p['invoiceId'] == id),
      ['date', 'createdAt'],
    );
    return _report(
      RestaurantReportKind.invoice,
      _l.reportInvoiceTitle(_text(invoice['number'])),
      _text(invoice['number']),
      _text(invoice['date']),
      [
        _facts([
          (_l.reportInvoiceSupplier, supplier['name']),
          (_l.reportInvoicePhone, supplier['phone']),
          (_l.reportInvoiceTotal, _ledger.invoiceTotal(invoice)),
          (_l.reportInvoicePaid, _ledger.invoicePaid(id)),
          (_l.reportInvoiceDue, _ledger.invoiceDue(id)),
        ]),
        ReportSection(
          _l.reportInvoiceLinesSection,
          [
            _l.reportInvoiceColMaterial,
            _l.reportInvoiceColUnit,
            _l.reportInvoiceColQtyCartonPiece,
            _l.reportInvoiceColPriceCartonPiece,
            _l.reportInvoiceColTotal,
          ],
          [
            for (final line
                in (invoice['lines']! as List).cast<Map<String, Object?>>())
              [
                _text(line['name']),
                _text(line['unit']),
                line.containsKey('quantityCartons')
                    ? '${line['quantityCartons']} / ${line['quantityPieces']}'
                    : _text(line['quantity']),
                line.containsKey('quantityCartons')
                    ? '${line['priceCarton']} / ${line['pricePiece']}'
                    : _text(line['price']),
                _text(_invoiceLine(line)),
              ],
          ],
        ),
        ReportSection(
          _l.reportInvoicePaymentsSection,
          [
            _l.reportInvoiceColDate,
            _l.reportInvoiceColPaidAmount,
            _l.reportInvoiceColForInvoice,
            _l.reportInvoiceColForDebt,
            _l.reportInvoiceColSourceNotes,
          ],
          [
            for (final p in payments)
              [
                _text(p['date']),
                _text(p['amount']),
                _text(p['invoiceAmount'] ?? p['amount']),
                _text(p['debtAmount'] ?? 0),
                '${_fundingText(p)} · ${p['note']}',
              ],
          ],
        ),
        _facts([
          (_l.reportInvoiceNotes, invoice['note']),
          (
            _l.reportInvoiceBalanceBefore,
            _ledger.balanceBefore(
              supplier['id']! as String,
              date: invoice['date']! as String,
              createdAt: invoice['createdAt']! as String,
              excludeId: id,
            ),
          ),
          (
            _l.reportInvoiceDebtAtExport,
            _ledger.debtAvailable(supplier['id']! as String),
          ),
          (
            _l.reportInvoiceTotalBalanceAtExport,
            _ledger.supplierBalance(supplier['id']! as String),
          ),
        ]),
      ],
    );
  }

  RestaurantReport sale(String id) {
    final sale = _find('sales', id), total = _saleTotal(_find('sales', id));
    final refunds = _rows('saleReturns')
        .where((r) => r['saleId'] == id)
        .toList();
    return _report(
      RestaurantReportKind.sale,
      _l.reportSaleTitle(_text(sale['number'])),
      _text(sale['number']),
      _text(sale['date']),
      [
        _facts([
          (_l.reportSaleOrderType, _orderType(sale['orderType'])),
          (_l.reportSaleStatus, _status(sale['status'])),
          if (sale['status'] == 'void')
            (_l.reportSaleVoidReason, sale['voidReason']),
          (_l.reportSaleNote, sale['note']),
        ]),
        ReportSection(
          _l.reportSaleItemsSection,
          [
            _l.reportSaleColItem,
            _l.reportSaleColUnit,
            _l.reportSaleColQty,
            _l.reportSaleColPrice,
            _l.reportSaleColTotal,
          ],
          [
            for (final line
                in (sale['lines']! as List).cast<Map<String, Object?>>())
              [
                _text(line['name']),
                _text(line['unit']),
                _text(line['quantity']),
                _text(line['price']),
                _text(_line(line)),
              ],
          ],
        ),
        _facts([
          (_l.reportSaleSubtotal, _saleSubtotal(sale)),
          (_l.reportSaleDiscount, sale['discount']),
          (_l.reportSaleTotal, total),
          (_l.reportSaleCashReceived, sale['paid']),
          (_l.reportSaleChange, _sum([_n(sale['paid']), -total])),
        ]),
        ReportSection(
          _l.reportSaleReturnsSection,
          [
            _l.reportSaleColReturnDate,
            _l.reportSaleColReturnReason,
            _l.reportSaleColReturnAmount,
          ],
          [
            for (final r in refunds)
              [_text(r['date']), _text(r['reason']), _text(r['amount'])],
          ],
        ),
        _facts([
          (
            _l.reportSaleRemainingAfterReturns,
            _sum([total, -_sum(refunds.map((r) => _n(r['amount'])))]),
          ),
        ]),
      ],
    );
  }

  RestaurantReport sales({
    SalesHistoryFilter filter = const SalesHistoryFilter(),
  }) {
    final result = SalesReport.build(
      document,
      filter: filter,
      compareText: compareText,
    );
    final selectedIds = result.sales.map((s) => s.snapshot['id']).toSet();
    final rows = _sorted(
      _rows('sales').where((s) => selectedIds.contains(s['id'])),
      ['date', 'createdAt'],
    );
    return _report(
      RestaurantReportKind.sales,
      _l.reportSalesSummaryTitle,
      '${filter.from}-${filter.to}',
      '${filter.from} — ${filter.to}',
      [
        _facts([
          (
            _l.reportSaleStatus,
            filter.status.isEmpty ? _l.commonAll : _status(filter.status),
          ),
          (
            _l.reportSaleOrderType,
            filter.orderType.isEmpty
                ? _l.commonAll
                : _orderType(filter.orderType),
          ),
          (_l.reportSalesSearch, filter.query),
          (_l.reportSalesAfterDiscount, result.completedTotal),
          (_l.reportSalesPeriodReturns, result.refunded),
          (_l.reportSalesNetCollectionNote, result.netMovement),
        ]),
        ReportSection(
          _l.reportSalesTableTitle,
          [
            _l.reportSalesColInvoice,
            _l.reportSalesColDateTime,
            _l.reportSalesColOrderType,
            _l.reportSalesColStatus,
            _l.reportSalesColTotal,
          ],
          [
            for (final s in rows)
              [
                _text(s['number']),
                '${s['date']} · ${s['createdAt']}',
                _orderType(s['orderType']),
                _status(s['status']),
                _text(_saleTotal(s)),
              ],
          ],
        ),
        ReportSection(
          _l.reportSalesReturnsTableTitle,
          [
            _l.reportSalesColInvoice,
            _l.commonDate,
            _l.commonReason,
            _l.commonAmountIqd,
          ],
          [
            for (final r in result.returns)
              [
                _text(_find('sales', r['saleId']! as String)['number']),
                _text(r['date']),
                _text(r['reason']),
                _text(r['amount']),
              ],
          ],
        ),
      ],
    );
  }

  RestaurantReport statement({
    String from = '',
    String to = '',
    String categoryId = '',
    SpendingSource source = SpendingSource.all,
  }) {
    final result = _cash.statement(
      from: from,
      to: to,
      categoryId: categoryId,
      source: source,
    );
    return _report(
      RestaurantReportKind.statement,
      _l.reportStatementTitle,
      '$from-$to',
      '$from — $to',
      [
        _facts([
          (
            _l.reportStatementColCategory,
            categoryId.isEmpty ? _l.commonAll : _category(categoryId),
          ),
          (
            _l.reportStatementSource,
            switch (source) {
              SpendingSource.all => _l.commonAll,
              SpendingSource.daily => _l.statementFundingDaily,
              SpendingSource.cash => _l.statementFundingCash,
            },
          ),
          (_l.statementDailyShare, result.dailyShare),
          (_l.statementCashShare, result.cashShare),
          (_l.reportDailyColTotal, result.total),
        ]),
        ReportSection(
          _l.reportStatementRowsTitle,
          [
            _l.reportStatementColDate,
            _l.reportStatementColCategory,
            _l.reportStatementColAmount,
            _l.reportStatementColOrigin,
            _l.reportStatementColDetails,
          ],
          [
            for (final e in result.rows)
              [
                _text(e['date']),
                _category(e['categoryId']),
                _text(e['amount']),
                _fundingText(e),
                _text(e['note']),
              ],
          ],
        ),
      ],
    );
  }

  RestaurantReport cash({String from = '', String to = '', String kind = ''}) {
    _range(from, to);
    if (![
      '',
      'cash',
      'transfer',
      'expense',
      'supplier-payment',
    ].contains(kind)) {
      throw const FormatException('Invalid cash movement filter.');
    }
    var balance = BigInt.zero, opening = BigInt.zero, closing = BigInt.zero;
    final rows = <List<String>>[];
    for (final m in _sorted(_cash.cashMovements, ['date', 'createdAt', 'id'])) {
      balance = _sum([
        balance,
        m['type'] == 'withdrawal' ? -_n(m['amount']) : _n(m['amount']),
      ]);
      final date = m['date']! as String;
      if (from.isNotEmpty && date.compareTo(from) < 0) opening = balance;
      if (to.isEmpty || date.compareTo(to) <= 0) closing = balance;
      if (_within(m, from, to) && (kind.isEmpty || m['kind'] == kind)) {
        rows.add([
          date,
          _movement(m['type']),
          _text(m['amount']),
          '$balance',
          m['kind'] == 'transfer'
              ? _l.reportCashTransferFromDaily
              : _text(m['note']),
        ]);
      }
    }
    return _report(
      RestaurantReportKind.cash,
      _l.reportCashTitle,
      '$from-$to',
      '$from — $to',
      [
        _facts([
          (_l.reportCashOpening, opening),
          (_l.reportCashClosing, closing),
          (
            _l.reportCashKindFilter,
            switch (kind) {
              'cash' => _l.reportCashKindManual,
              'transfer' => _l.reportCashTransferFromDaily,
              'expense' => _l.reportCashKindExpense,
              'supplier-payment' => _l.reportCashKindSupplierPayment,
              _ => _l.commonAll,
            },
          ),
          (_l.commonNote, _l.reportCashNote),
        ]),
        ReportSection(_l.reportCashTableTitle, [
          _l.commonDate,
          _l.reportDailyColMovement,
          _l.commonAmountIqd,
          _l.reportCashColBalanceAfter,
          _l.reportDailyColDetails,
        ], rows),
      ],
    );
  }

  RestaurantReport payment(String id) {
    final p = _find('payments', id),
        supplier = _find('suppliers', p['supplierId']! as String);
    final invoiceId = p['invoiceId'] as String?;
    final hasInvoice = invoiceId != null && invoiceId.isNotEmpty;
    final ledger = _ledger
        .ledger(p['supplierId']! as String)
        .firstWhere((e) => e.type == 'payment' && e.id == id);
    return _report(
      RestaurantReportKind.payment,
      _l.reportPaymentTitle,
      id,
      _text(p['date']),
      [
        _facts([
          (_l.reportInvoiceSupplier, supplier['name']),
          (
            _l.reportPaymentReference,
            hasInvoice
                ? _l.reportPaymentInvoiceRef(
                    _text(_find('invoices', invoiceId)['number']),
                  )
                : _l.reportPaymentDebtRef,
          ),
          (_l.reportPaymentAmountPaid, p['amount']),
          (
            _l.reportInvoiceColForInvoice,
            p['invoiceAmount'] ?? (hasInvoice ? p['amount'] : 0),
          ),
          (
            _l.reportInvoiceColForDebt,
            p['debtAmount'] ?? (hasInvoice ? 0 : p['amount']),
          ),
          (_l.reportPaymentBalanceAfter, ledger.balance),
          (_l.reportPaymentFundingSource, _fundingText(p)),
          (_l.commonNote, p['note']),
        ]),
      ],
    );
  }
}
