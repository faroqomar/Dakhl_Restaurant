import 'package:flutter/material.dart';
import 'package:madar_domain/madar_domain.dart';

import '../l10n/l10n.dart';

import '../shell/shell_view_model.dart';
import '../ui/components.dart';
import '../ui/dialogs.dart';
import '../ui/theme.dart';
import 'catalog_formatters.dart';
import 'catalog_read_model.dart';
import 'catalog_stock_history.dart';
import 'catalog_view_model.dart';
import 'stock_reversal_dialog.dart';

Future<void> showStockHistoryDialog(
  BuildContext context, {
  required CatalogViewModel viewModel,
  required CatalogProduct product,
  ShellViewModel? shell,
  DateOnly? today,
  void Function(String saleId)? onNavigateSale,
  void Function(String returnId)? onNavigateReturn,
}) => showDakhlDialog<void>(
  context: context,
  title: l10nOf(context).stockHistoryTitle,
  subtitle: l10nOf(context).stockHistorySubtitle(
    product.name,
    '${today ?? CatalogFormatters.today()}',
    CatalogFormatters.formatQuantity(product.availableUnits),
    CatalogFormatters.displayUnit(product.unit, l10nOf(context)),
  ),
  wide: true,
  body: StockHistoryDialog(
    viewModel: viewModel,
    product: product,
    shell: shell,
    today: today ?? CatalogFormatters.today(),
    onNavigateSale: onNavigateSale == null
        ? null
        : (saleId) {
            Navigator.of(context, rootNavigator: true).pop();
            onNavigateSale(saleId);
          },
    onNavigateReturn: onNavigateReturn == null
        ? null
        : (returnId) {
            Navigator.of(context, rootNavigator: true).pop();
            onNavigateReturn(returnId);
          },
  ),
  actions: [
    Builder(
      builder: (dialogContext) => DakhlButton(
        label: l10nOf(context).actionClose,
        kind: DakhlButtonKind.secondary,
        onPressed: () => Navigator.of(dialogContext).pop(),
      ),
    ),
  ],
);

class StockHistoryDialog extends StatefulWidget {
  const StockHistoryDialog({
    super.key,
    required this.viewModel,
    required this.product,
    this.shell,
    required this.today,
    this.onNavigateSale,
    this.onNavigateReturn,
  });

  final CatalogViewModel viewModel;
  final CatalogProduct product;
  final ShellViewModel? shell;
  final DateOnly today;
  final void Function(String saleId)? onNavigateSale;
  final void Function(String returnId)? onNavigateReturn;

  @override
  State<StockHistoryDialog> createState() => _StockHistoryDialogState();
}

class _StockHistoryDialogState extends State<StockHistoryDialog> {
  late CatalogEditSession _session;
  int _page = 1;
  @override
  void initState() {
    super.initState();
    _session = widget.viewModel.beginEdit();
    widget.viewModel.addListener(_onModelChange);
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_onModelChange);
    super.dispose();
  }

  void _onModelChange() {
    if (mounted) setState(() {});
  }

  bool get _current =>
      widget.viewModel.repository.snapshot == _session.snapshot;

  bool _hasSavedSale(String id) {
    final account = widget.viewModel.repository.document;
    if (!_current || account == null) return false;
    return (account.toJson()['sales']! as List)
            .cast<Map<String, Object?>>()
            .where((sale) => sale['id'] == id)
            .length ==
        1;
  }

  void _onSaleTap(String saleId) {
    if (!_hasSavedSale(saleId)) {
      showDakhlToast(context, l10nOf(context).stockHistorySaleNotFound);
      return;
    }
    final open = widget.onNavigateSale;
    if (open != null) {
      open(saleId);
    } else {
      showDakhlToast(context, l10nOf(context).stockHistorySaleOpenError);
    }
  }

  void _onReturnTap(String returnId) {
    final account = widget.viewModel.repository.document;
    if (!_current || account == null) {
      showDakhlToast(context, l10nOf(context).stockHistoryStaleReload);
      return;
    }
    final records = (account.toJson()['saleReturns']! as List)
        .cast<Map<String, Object?>>()
        .where((record) => record['id'] == returnId)
        .toList(growable: false);
    if (records.length != 1 ||
        !_hasSavedSale(records.single['saleId']! as String)) {
      showDakhlToast(context, l10nOf(context).stockHistoryReturnSaleMissing);
      return;
    }
    final openReturn = widget.onNavigateReturn;
    if (openReturn != null) {
      openReturn(returnId);
    } else {
      _onSaleTap(records.single['saleId']! as String);
    }
  }

  Future<void> _handleReverse(Map<String, Object?> rawEntry) async {
    if (widget.viewModel.repository.snapshot != _session.snapshot) {
      setState(() {});
      return;
    }
    final reversed = await showStockReversalDialog(
      context,
      viewModel: widget.viewModel,
      product: widget.product,
      originalEntry: rawEntry,
      shell: widget.shell,
    );
    if (reversed == true && mounted) {
      _session = widget.viewModel.beginEdit();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final account = widget.viewModel.repository.document;
    if (account == null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: DakhlEmptyState(
          title: l10nOf(context).stockHistoryNoDataTitle,
          message: l10nOf(context).stockHistoryNoAccountsMessage,
        ),
      );
    }

    if (widget.viewModel.repository.snapshot != _session.snapshot) {
      return DakhlStatus(
        message: CatalogFormatters.errorMessage(
          'stale_revision',
          l10nOf(context),
        ),
        kind: DakhlStatusKind.error,
      );
    }
    final history = widget.viewModel.stockHistoryAt(
      widget.product.id,
      today: widget.today,
    );
    final page = CatalogStockHistoryPage(history, _page);
    final items = page.items;

    return LayoutBuilder(
      builder: (context, constraints) {
        final stacked = DakhlTokens.stacked(context, constraints.maxWidth);

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Notice banner about chronological order and future entries
              DakhlPanel(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: DakhlTokens.green,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10nOf(context).stockHistoryInfoBanner,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              if (items.isEmpty)
                DakhlEmptyState(
                  title: l10nOf(context).stockHistoryEmptyTitle,
                  message: l10nOf(context).stockHistoryEmptyMessage,
                )
              else if (stacked)
                // Card list for narrow screens
                Column(
                  children: [
                    for (final item in items)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: DakhlPanel(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 8,
                                runSpacing: 4,
                                children: [
                                  Wrap(
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: 6,
                                    runSpacing: 4,
                                    children: [
                                      Text(
                                        item.effectiveDate.toString(),
                                        style: DakhlTokens.numberStyle.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      if (item.isFuture) ...[
                                        DakhlBadge(
                                          l10nOf(context)
                                              .stockHistoryFutureBadge,
                                        ),
                                      ],
                                    ],
                                  ),
                                  Text(
                                    item.deltaUnits >= BigInt.zero
                                        ? '+${CatalogFormatters.formatQuantity(item.deltaUnits)}'
                                        : CatalogFormatters.formatQuantity(
                                            item.deltaUnits,
                                          ),
                                    textDirection: TextDirection.ltr,
                                    style: DakhlTokens.numberStyle.copyWith(
                                      color: item.deltaUnits >= BigInt.zero
                                          ? DakhlTokens.green
                                          : DakhlTokens.red,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 8,
                                runSpacing: 4,
                                children: [
                                  Text(
                                    '${item.kindLabel(l10nOf(context))}${item.detail(l10nOf(context)).isNotEmpty ? ' · ${item.detail(l10nOf(context))}' : ''}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall,
                                  ),
                                  Text(
                                    l10nOf(context).stockHistoryRunningBalance(
                                      CatalogFormatters.formatQuantity(
                                        item.runningBalanceUnits,
                                      ),
                                      CatalogFormatters.displayUnit(
                                        widget.product.unit,
                                        l10nOf(context),
                                      ),
                                    ),
                                    style: DakhlTokens.numberStyle.copyWith(
                                      fontSize: 13,
                                      color: DakhlTokens.muted,
                                    ),
                                  ),
                                ],
                              ),
                              if (item.saleId != null) ...[
                                const SizedBox(height: 6),
                                Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: TextButton.icon(
                                    onPressed: () => _onSaleTap(item.saleId!),
                                    icon: const Icon(
                                      Icons.receipt_outlined,
                                      size: 16,
                                    ),
                                    label: Text(
                                      l10nOf(context)
                                          .stockHistoryViewSale(item.saleId!),
                                    ),
                                  ),
                                ),
                              ],
                              if (item.returnId != null) ...[
                                const SizedBox(height: 6),
                                Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: TextButton.icon(
                                    onPressed: () =>
                                        _onReturnTap(item.returnId!),
                                    icon: const Icon(
                                      Icons.assignment_return_outlined,
                                      size: 16,
                                    ),
                                    label: Text(
                                      l10nOf(
                                        context,
                                      ).stockHistoryViewReturn(item.returnId!),
                                    ),
                                  ),
                                ),
                              ],
                              if (item.isReversible &&
                                  item.rawStockEntry != null) ...[
                                const SizedBox(height: 6),
                                Align(
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: DakhlButton(
                                    label: l10nOf(context)
                                        .stockHistoryReverseAction,
                                    kind: DakhlButtonKind.quiet,
                                    onPressed: () =>
                                        _handleReverse(item.rawStockEntry!),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                  ],
                )
              else
                // Clean data table for wide screens
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: constraints.maxWidth),
                    child: DataTable(
                      headingRowColor: const WidgetStatePropertyAll(
                        DakhlTokens.soft,
                      ),
                      columns: [
                        DataColumn(
                          label: Text(l10nOf(context).stockHistoryColDate),
                        ),
                        DataColumn(
                          label: Text(l10nOf(context).stockHistoryColMovement),
                          numeric: true,
                        ),
                        DataColumn(
                          label: Text(
                            l10nOf(context).stockHistoryColBalanceAfter,
                          ),
                          numeric: true,
                        ),
                        DataColumn(
                          label: Text(l10nOf(context).stockHistoryColSource),
                        ),
                        DataColumn(
                          label: Text(l10nOf(context).stockHistoryColAction),
                        ),
                      ],
                      rows: [
                        for (final item in items)
                          DataRow(
                            cells: [
                              DataCell(
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      item.effectiveDate.toString(),
                                      style: DakhlTokens.numberStyle,
                                    ),
                                    if (item.isFuture) ...[
                                      const SizedBox(width: 6),
                                      DakhlBadge(
                                        l10nOf(context).stockHistoryFutureBadge,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              DataCell(
                                Text(
                                  item.deltaUnits >= BigInt.zero
                                      ? '+${CatalogFormatters.formatQuantity(item.deltaUnits)}'
                                      : CatalogFormatters.formatQuantity(
                                          item.deltaUnits,
                                        ),
                                  textDirection: TextDirection.ltr,
                                  style: DakhlTokens.numberStyle.copyWith(
                                    color: item.deltaUnits >= BigInt.zero
                                        ? DakhlTokens.green
                                        : DakhlTokens.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              DataCell(
                                Text(
                                  CatalogFormatters.formatQuantity(
                                    item.runningBalanceUnits,
                                  ),
                                  textDirection: TextDirection.ltr,
                                  style: DakhlTokens.numberStyle,
                                ),
                              ),
                              DataCell(
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(item.kindLabel(l10nOf(context))),
                                    if (item.saleId != null) ...[
                                      const SizedBox(width: 6),
                                      InkWell(
                                        onTap: () => _onSaleTap(item.saleId!),
                                        child: Text(
                                          item.saleId!,
                                          style: const TextStyle(
                                            color: DakhlTokens.green,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                    ] else if (item.returnId != null) ...[
                                      const SizedBox(width: 6),
                                      InkWell(
                                        onTap: () =>
                                            _onReturnTap(item.returnId!),
                                        child: Text(
                                          item.returnId!,
                                          style: const TextStyle(
                                            color: DakhlTokens.green,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                    ],
                                    if (item.detail(l10nOf(context)).isNotEmpty)
                                      Text(
                                        ' · ${item.detail(l10nOf(context))}',
                                      ),
                                  ],
                                ),
                              ),
                              DataCell(
                                item.isReversible && item.rawStockEntry != null
                                    ? DakhlButton(
                                        label: l10nOf(context)
                                            .stockHistoryReverseAction,
                                        kind: DakhlButtonKind.quiet,
                                        onPressed: () =>
                                            _handleReverse(item.rawStockEntry!),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              if (page.pageCount > 1) ...[
                const SizedBox(height: 16),
                DakhlPagination(
                  caption: l10nOf(context).stockHistoryPagination(
                    page.page,
                    page.pageCount,
                    history.length,
                  ),
                  onPrevious: page.page > 1
                      ? () => setState(() => _page = page.page - 1)
                      : null,
                  onNext: page.page < page.pageCount
                      ? () => setState(() => _page = page.page + 1)
                      : null,
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
