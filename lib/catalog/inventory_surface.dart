import 'package:flutter/material.dart';
import 'package:madar_domain/madar_domain.dart';

import '../l10n/l10n.dart';

import '../accounts/accounts_view_model.dart';
import '../shell/shell_routes.dart';
import '../shell/shell_view_model.dart';
import '../ui/components.dart';
import '../ui/icons.dart';
import '../ui/theme.dart';
import 'catalog_formatters.dart';
import 'catalog_read_model.dart';
import 'catalog_view_model.dart';
import 'product_form_dialog.dart';
import 'product_photo_draft_controller.dart';
import 'stock_history_dialog.dart';
import 'stock_movement_dialog.dart';

/// Account-scoped inventory route surface for single-restaurant catalog management.
class InventorySurface extends StatefulWidget {
  const InventorySurface({
    super.key,
    required this.model,
    this.accounts,
    this.shell,
    this.today,
    this.onOpenSale,
  });

  final CatalogViewModel? model;
  final AccountsViewModel? accounts;
  final ShellViewModel? shell;
  final DateOnly? today;
  final ValueChanged<String>? onOpenSale;

  @override
  State<InventorySurface> createState() => _InventorySurfaceState();
}

class _InventorySurfaceState extends State<InventorySurface> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.model?.query ?? '');
    widget.model?.addListener(_onModelChange);
    widget.accounts?.addListener(_onModelChange);
  }

  @override
  void didUpdateWidget(InventorySurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.model != widget.model) {
      oldWidget.model?.removeListener(_onModelChange);
      widget.model?.addListener(_onModelChange);
      if (widget.model != null &&
          _searchController.text != widget.model!.query) {
        _searchController.text = widget.model!.query;
      }
    }
    if (oldWidget.accounts != widget.accounts) {
      oldWidget.accounts?.removeListener(_onModelChange);
      widget.accounts?.addListener(_onModelChange);
    }
  }

  @override
  void dispose() {
    widget.model?.removeListener(_onModelChange);
    widget.accounts?.removeListener(_onModelChange);
    _searchController.dispose();
    super.dispose();
  }

  void _onModelChange() {
    if (mounted) setState(() {});
  }

  DateOnly get _effectiveToday => widget.today ?? CatalogFormatters.today();

  void _openCreateDialog() {
    final model = widget.model;
    if (model == null) return;
    showProductCreateDialog(
      context,
      viewModel: model,
      shell: widget.shell,
      today: _effectiveToday,
    );
  }

  void _openEditDialog(String productId) {
    final model = widget.model;
    if (model == null) return;
    showProductEditDialog(
      context,
      viewModel: model,
      productId: productId,
      shell: widget.shell,
    );
  }

  void _openStockMovementDialog(CatalogProduct product) {
    final model = widget.model;
    if (model == null) return;
    showStockMovementDialog(
      context,
      viewModel: model,
      product: product,
      shell: widget.shell,
      today: _effectiveToday,
    );
  }

  void _openStockHistoryDialog(CatalogProduct product) {
    final model = widget.model;
    if (model == null) return;
    showStockHistoryDialog(
      context,
      viewModel: model,
      product: product,
      shell: widget.shell,
      today: _effectiveToday,
      onNavigateSale: widget.onOpenSale,
    );
  }

  @override
  Widget build(BuildContext context) {
    final accounts = widget.accounts;
    final model = widget.model;

    // Loading / uninitialized account state
    if (accounts != null && accounts.state == AccountsState.loading) {
      return Center(
        child: DakhlLoadingState(message: l10nOf(context).inventoryLoading),
      );
    }

    // Absent or protected state
    if (accounts != null && accounts.state == AccountsState.absent) {
      return Center(
        child: DakhlEmptyState(
          title: l10nOf(context).inventoryNoAccountsTitle,
          message: l10nOf(context).inventoryNoAccountsMessage,
        ),
      );
    }

    final doc = accounts?.document;
    if (model == null || doc == null) {
      return Center(
        child: DakhlEmptyState(
          title: l10nOf(context).commonEmptyTitle,
          message: l10nOf(context).inventoryEmptyMessage,
        ),
      );
    }

    final inventory = model.inventoryModelAt(_effectiveToday);
    final catalogPage = inventory?.inventory(
      query: model.query,
      group: model.group,
      status: model.status,
      page: model.page,
    );
    if (catalogPage == null) {
      return Center(
        child: DakhlEmptyState(
          title: l10nOf(context).commonEmptyTitle,
          message: l10nOf(context).inventoryEmptyMessage,
        ),
      );
    }

    final allProductsCount = inventory!.products.length;
    final groups = inventory.inventoryGroups;
    final lowStockCount = inventory.lowStockCount;

    return LayoutBuilder(
      builder: (context, constraints) {
        final gutter = DakhlTokens.gutter(constraints.maxWidth);
        final stacked = DakhlTokens.stacked(context, constraints.maxWidth);

        return SingleChildScrollView(
          padding: EdgeInsets.all(gutter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Row: Title, Subtitle, and Add Product Button
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 10,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          l10nOf(context).inventoryTitle,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: DakhlTokens.ink,
                              ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10nOf(context).inventorySubtitle,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: DakhlTokens.muted),
                      ),
                    ],
                  ),
                  DakhlButton(
                    label: l10nOf(context).inventoryAddProduct,
                    icon: DakhlIconKind.plus,
                    kind: DakhlButtonKind.primary,
                    onPressed: _openCreateDialog,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Low-Stock Attention Banner (if any item needs restock)
              if (lowStockCount > 0) ...[
                DakhlPanel(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          const Icon(
                            Icons.warning_amber_rounded,
                            color: DakhlTokens.green,
                            size: 22,
                          ),
                          Text(
                            l10nOf(context)
                                .salesInventoryLowStockAlert(lowStockCount),
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: DakhlTokens.ink,
                                ),
                          ),
                        ],
                      ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          DakhlButton(
                            label: l10nOf(context).inventoryShowLowStock,
                            kind: DakhlButtonKind.quiet,
                            onPressed: () {
                              model.filter(status: InventoryStatus.low);
                            },
                          ),
                          if (widget.shell != null)
                            DakhlButton(
                              label: l10nOf(context).inventoryOpenSales,
                              kind: DakhlButtonKind.quiet,
                              onPressed: () {
                                widget.shell?.navigate(ShellRoutes.sales);
                              },
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Filter Bar: Search, Status Dropdown, Group Dropdown
              DakhlFilterBar(
                actions: [
                  if (model.query.isNotEmpty ||
                      model.group.isNotEmpty ||
                      model.status != InventoryStatus.active)
                    DakhlButton(
                      label: l10nOf(context).actionResetFilters,
                      kind: DakhlButtonKind.quiet,
                      onPressed: () {
                        _searchController.clear();
                        model.filter(
                          query: '',
                          group: '',
                          status: InventoryStatus.active,
                        );
                      },
                    ),
                ],
                children: [
                  // Search Field
                  DakhlField(
                    label: l10nOf(context).inventorySearchLabel,
                    controller: _searchController,
                    hintText: l10nOf(context).inventorySearchHint,
                    compact: true,
                    onChanged: (text) {
                      model.filter(query: text);
                    },
                  ),

                  // Status Selector
                  DakhlSelect<InventoryStatus>(
                    label: l10nOf(context).inventoryColStatus,
                    value: model.status,
                    compact: true,
                    items: [
                      DropdownMenuItem(
                        value: InventoryStatus.active,
                        child: Text(l10nOf(context).inventoryFilterActive),
                      ),
                      DropdownMenuItem(
                        value: InventoryStatus.all,
                        child: Text(l10nOf(context).inventoryFilterAll),
                      ),
                      DropdownMenuItem(
                        value: InventoryStatus.low,
                        child: Text(l10nOf(context).inventoryFilterLow),
                      ),
                      DropdownMenuItem(
                        value: InventoryStatus.out,
                        child: Text(l10nOf(context).inventoryFilterOut),
                      ),
                      DropdownMenuItem(
                        value: InventoryStatus.archived,
                        child: Text(l10nOf(context).inventoryFilterArchived),
                      ),
                    ],
                    onChanged: (status) {
                      if (status != null) {
                        model.filter(status: status);
                      }
                    },
                  ),

                  // Group Selector
                  DakhlSelect<String>(
                    label: l10nOf(context).inventoryGroupFilterLabel,
                    value: model.group,
                    compact: true,
                    items: [
                      DropdownMenuItem(
                        value: '',
                        child: Text(l10nOf(context).inventoryFilterAll),
                      ),
                      for (final g in groups)
                        DropdownMenuItem(value: g, child: Text(g)),
                    ],
                    onChanged: (group) {
                      if (group != null) {
                        model.filter(group: group);
                      }
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Main Content: Empty State, Search Miss, Table / Cards
              if (allProductsCount == 0)
                // empty-inventory panel (approved panel 9)
                DakhlPanel(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 36,
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.inventory_2_outlined,
                        size: 48,
                        color: DakhlTokens.green,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10nOf(context).inventoryFirstProductTitle,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: DakhlTokens.ink,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10nOf(context).inventoryFirstProductMessage,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: DakhlTokens.muted),
                      ),
                      const SizedBox(height: 20),
                      DakhlButton(
                        label: l10nOf(context).inventoryAddProduct,
                        icon: DakhlIconKind.plus,
                        kind: DakhlButtonKind.primary,
                        onPressed: _openCreateDialog,
                      ),
                    ],
                  ),
                )
              else if (catalogPage.items.isEmpty)
                // Filter Miss
                DakhlPanel(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 36,
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.search_off_outlined,
                        size: 44,
                        color: DakhlTokens.muted,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10nOf(context).inventoryNoMatchTitle,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10nOf(context).inventoryNoMatchMessage,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: DakhlTokens.muted),
                      ),
                    ],
                  ),
                )
              else if (stacked)
                // Phone / Narrow Card List
                Column(
                  children: [
                    for (final product in catalogPage.items)
                      _ProductCardNarrow(
                        product: product,
                        onEdit: () => _openEditDialog(product.id),
                        onStock: () => _openStockMovementDialog(product),
                        onHistory: () => _openStockHistoryDialog(product),
                      ),
                  ],
                )
              else
                // Wide Desktop Table
                DakhlPanel(
                  padding: EdgeInsets.zero,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      DakhlTokens.panelRadius,
                    ),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minWidth: constraints.maxWidth - (gutter * 2),
                        ),
                        child: DataTable(
                          headingRowColor: const WidgetStatePropertyAll(
                            DakhlTokens.soft,
                          ),
                          horizontalMargin: 16,
                          columnSpacing: 20,
                          columns: [
                            DataColumn(
                              label: Text(l10nOf(context).inventoryColProduct),
                            ),
                            DataColumn(
                              label: Text(l10nOf(context).inventoryColPrice),
                              numeric: true,
                            ),
                            DataColumn(
                              label: Text(
                                l10nOf(context).inventoryColAvailable,
                              ),
                              numeric: true,
                            ),
                            DataColumn(
                              label: Text(l10nOf(context).inventoryColStatus),
                            ),
                            DataColumn(
                              label: Text(l10nOf(context).inventoryColActions),
                            ),
                          ],
                          rows: [
                            for (final product in catalogPage.items)
                              DataRow(
                                cells: [
                                  // Product name, group, code & photo thumbnail
                                  DataCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (product.photo != null &&
                                            ProductPhotoReference.assetPaths
                                                .containsKey(product.photo))
                                          Padding(
                                            padding:
                                                const EdgeInsetsDirectional.only(
                                                  end: 10,
                                                ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              child: Image.asset(
                                                ProductPhotoReference
                                                    .assetPaths[product.photo]!,
                                                width: 36,
                                                height: 36,
                                                fit: BoxFit.cover,
                                                errorBuilder: (_, _, _) =>
                                                    const SizedBox(
                                                      width: 36,
                                                      height: 36,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              product.name,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            Text(
                                              '${product.group.isNotEmpty ? product.group : l10nOf(context).inventoryGeneralGroup}${product.code.isNotEmpty ? ' · ${product.code}' : ''}',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color: DakhlTokens.muted,
                                                    fontSize: 12,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Price
                                  DataCell(
                                    Text(
                                      CatalogFormatters.formatPrice(
                                        product.price,
                                      ),
                                      textDirection: TextDirection.ltr,
                                      style: DakhlTokens.numberStyle.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),

                                  // Available Units
                                  DataCell(
                                    Text(
                                      product.tracked
                                          ? '${CatalogFormatters.formatQuantity(product.availableUnits)} ${CatalogFormatters.displayUnit(product.unit, l10nOf(context))}'
                                          : l10nOf(context).inventoryUntracked,
                                      textDirection: TextDirection.ltr,
                                      style: DakhlTokens.numberStyle.copyWith(
                                        color: product.tracked && product.low
                                            ? DakhlTokens.red
                                            : DakhlTokens.ink,
                                        fontWeight:
                                            product.tracked && product.low
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ),

                                  // Status Badge
                                  DataCell(
                                    DakhlBadge(
                                      product.statusLabel(l10nOf(context)),
                                      error: product.low || product.archived,
                                    ),
                                  ),

                                  // Action Buttons
                                  DataCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        DakhlButton(
                                          label: l10nOf(context).actionEdit,
                                          kind: DakhlButtonKind.quiet,
                                          onPressed: () =>
                                              _openEditDialog(product.id),
                                        ),
                                        if (product.tracked) ...[
                                          const SizedBox(width: 4),
                                          DakhlButton(
                                            label: l10nOf(context)
                                                .inventoryMovementButton,
                                            kind: DakhlButtonKind.quiet,
                                            onPressed: () =>
                                                _openStockMovementDialog(
                                                  product,
                                                ),
                                          ),
                                          const SizedBox(width: 4),
                                          DakhlButton(
                                            label: l10nOf(context)
                                                .inventoryHistoryButton,
                                            kind: DakhlButtonKind.quiet,
                                            onPressed: () =>
                                                _openStockHistoryDialog(
                                                  product,
                                                ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 16),

              // Pagination Controls
              if (catalogPage.pageCount > 1) ...[
                DakhlPagination(
                  caption: l10nOf(context).inventoryPaginationCaption(
                    catalogPage.page,
                    catalogPage.pageCount,
                    catalogPage.total,
                  ),
                  onPrevious: catalogPage.page > 1
                      ? () => model.selectPage(catalogPage.page - 1)
                      : null,
                  onNext: catalogPage.page < catalogPage.pageCount
                      ? () => model.selectPage(catalogPage.page + 1)
                      : null,
                ),
                const SizedBox(height: 16),
              ],

              // Footer notice from approved design
              Text(
                l10nOf(context).inventoryFooterNote,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: DakhlTokens.muted, height: 1.5),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ProductCardNarrow extends StatelessWidget {
  const _ProductCardNarrow({
    required this.product,
    required this.onEdit,
    required this.onStock,
    required this.onHistory,
  });

  final CatalogProduct product;
  final VoidCallback onEdit;
  final VoidCallback onStock;
  final VoidCallback onHistory;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: DakhlPanel(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (product.photo != null &&
                  ProductPhotoReference.assetPaths.containsKey(product.photo))
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      ProductPhotoReference.assetPaths[product.photo]!,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          const SizedBox(width: 50, height: 50),
                    ),
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${product.group.isNotEmpty ? product.group : l10nOf(context).inventoryGeneralGroup}${product.code.isNotEmpty ? ' · ${product.code}' : ''}',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: DakhlTokens.muted),
                    ),
                  ],
                ),
              ),
              DakhlBadge(
                product.statusLabel(l10nOf(context)),
                error: product.low || product.archived,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              Text(
                l10nOf(context).inventoryCardPrice(
                  CatalogFormatters.formatPrice(product.price),
                ),
                style: DakhlTokens.numberStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(
                product.tracked
                    ? l10nOf(context).inventoryCardAvailable(
                        CatalogFormatters.formatQuantity(
                          product.availableUnits,
                        ),
                        CatalogFormatters.displayUnit(
                          product.unit,
                          l10nOf(context),
                        ),
                      )
                    : l10nOf(context).inventoryUntracked,
                style: DakhlTokens.numberStyle.copyWith(
                  color: product.tracked && product.low
                      ? DakhlTokens.red
                      : DakhlTokens.ink,
                  fontWeight: product.tracked && product.low
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            alignment: WrapAlignment.end,
            children: [
              DakhlButton(
                label: l10nOf(context).actionEdit,
                kind: DakhlButtonKind.quiet,
                onPressed: onEdit,
              ),
              if (product.tracked) ...[
                DakhlButton(
                  label: l10nOf(context).inventoryMovementButton,
                  kind: DakhlButtonKind.quiet,
                  onPressed: onStock,
                ),
                DakhlButton(
                  label: l10nOf(context).inventoryHistoryButton,
                  kind: DakhlButtonKind.quiet,
                  onPressed: onHistory,
                ),
              ],
            ],
          ),
        ],
      ),
    ),
  );
}
