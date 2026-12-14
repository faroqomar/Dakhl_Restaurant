import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import 'components.dart';
import 'dialogs.dart';
import 'icons.dart';
import 'theme.dart';

/// All prices/totals are fixed presentation strings. This is not a sale engine.
@immutable
class DakhlCatalogItem {
  const DakhlCatalogItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.photoAsset,
    required this.stockCaption,
  });
  final String id, name, category, price, photoAsset, stockCaption;
}

/// Maps the fixed Arabic presentation fixture strings to display text. The
/// fixture strings stay as stable identifiers (category filters, tests).
String phase01FixtureDisplay(AppLocalizations l10n, String value) =>
    switch (value) {
      'كل الأصناف' => l10n.salesAllItems,
      'المشاوي' => l10n.demoCatGrills,
      'الدجاج' => l10n.demoCatChicken,
      'الدليمية' => l10n.demoCatDulaimiya,
      'الإضافات' => l10n.demoCatSides,
      'المشروبات' => l10n.demoCatDrinks,
      'كباب لحم' => l10n.photoBeefKebab,
      'كباب دجاج' => l10n.photoChickenKebab,
      'دجاج مشوي' => l10n.photoGrilledChicken,
      'دليمية دجاج' => l10n.uiDemoItemChickenDulaimiya,
      'تمن أحمر' => l10n.photoRedRice,
      'صحن مقبلات' => l10n.uiDemoItemAppetizerPlate,
      'ماء' => l10n.photoWater,
      'مشروب غازي' => l10n.photoCola,
      'بالمخزن 18 · بالطلب 2 قطعة' => l10n.demoStockBeef,
      'بالمخزن 18 · بالطلب 0 قطعة' => l10n.demoStockChicken,
      'بالمخزن 19 · بالطلب 0 قطعة' => l10n.demoStockGrill,
      'بالمخزن 20 · بالطلب 0 قطعة' => l10n.demoStockRiceChicken,
      'بالمخزن 20 · بالطلب 1 قطعة' => l10n.demoStockRice,
      'بالمخزن 2 · بالطلب 0 قطعة' => l10n.demoStockWater,
      'صالة' || 'سفري' || 'توصيل' => l10n.displayOrderType(value),
      _ => value,
    };

const phase01CatalogFixture = [
  DakhlCatalogItem(
    id: 'beef',
    name: 'كباب لحم',
    category: 'المشاوي',
    price: '12,000',
    photoAsset: 'assets/ui/beef-kebab-480.webp',
    stockCaption: 'بالمخزن 18 · بالطلب 2 قطعة',
  ),
  DakhlCatalogItem(
    id: 'chicken',
    name: 'كباب دجاج',
    category: 'المشاوي',
    price: '8,000',
    photoAsset: 'assets/ui/chicken-kebab-480.webp',
    stockCaption: 'بالمخزن 18 · بالطلب 0 قطعة',
  ),
  DakhlCatalogItem(
    id: 'grill',
    name: 'دجاج مشوي',
    category: 'الدجاج',
    price: '10,000',
    photoAsset: 'assets/ui/grilled-chicken-480.webp',
    stockCaption: 'بالمخزن 19 · بالطلب 0 قطعة',
  ),
  DakhlCatalogItem(
    id: 'rice-chicken',
    name: 'دليمية دجاج',
    category: 'الدليمية',
    price: '15,000',
    photoAsset: 'assets/ui/dulaimiya-480.webp',
    stockCaption: 'بالمخزن 20 · بالطلب 0 قطعة',
  ),
  DakhlCatalogItem(
    id: 'rice',
    name: 'تمن أحمر',
    category: 'الإضافات',
    price: '2,000',
    photoAsset: 'assets/ui/red-rice-480.webp',
    stockCaption: 'بالمخزن 20 · بالطلب 1 قطعة',
  ),
  DakhlCatalogItem(
    id: 'appetizers',
    name: 'صحن مقبلات',
    category: 'الإضافات',
    price: '3,000',
    photoAsset: 'assets/ui/appetizers-480.webp',
    stockCaption: 'بالمخزن 20 · بالطلب 0 قطعة',
  ),
  DakhlCatalogItem(
    id: 'water',
    name: 'ماء',
    category: 'المشروبات',
    price: '500',
    photoAsset: 'assets/ui/water-480.webp',
    stockCaption: 'بالمخزن 2 · بالطلب 0 قطعة',
  ),
  DakhlCatalogItem(
    id: 'cola',
    name: 'مشروب غازي',
    category: 'المشروبات',
    price: '1,000',
    photoAsset: 'assets/ui/cola-480.webp',
    stockCaption: 'بالمخزن 20 · بالطلب 0 قطعة',
  ),
];

class Phase01RouteSurface extends StatelessWidget {
  const Phase01RouteSurface({
    super.key,
    required this.routeId,
    this.formDraft = const {},
    this.onFormChanged,
    this.onFormDiscard,
    this.ticketPresentation = const {},
    this.onTicketChanged,
    this.searchFocusNode,
    this.onCheckout,
  });
  final String routeId;
  final Map<String, String> formDraft, ticketPresentation;
  final ValueChanged<Map<String, String>>? onFormChanged, onTicketChanged;
  final VoidCallback? onFormDiscard;
  final FocusNode? searchFocusNode;
  final VoidCallback? onCheckout;

  /// Stable Arabic route captions kept for compatibility; display text comes
  /// from [labelFor].
  static const labels = {
    'sales': 'المبيعات',
    'sale-history': 'سجل المبيعات',
    'inventory': 'المخزن',
    'expenses': 'المصاريف اليومية',
    'statement': 'كشف الحساب',
    'suppliers': 'الموردون',
    'invoices': 'فواتير المشتريات',
    'materials': 'المواد والأسعار',
    'payments': 'التسديدات',
    'cash': 'القاصة',
    'categories': 'الخانات',
    'settings': 'الإعدادات',
  };
  static String labelFor(AppLocalizations l10n, String routeId) =>
      switch (routeId) {
        'sale-history' => l10n.navSaleHistory,
        'inventory' => l10n.navInventory,
        'expenses' => l10n.navExpenses,
        'statement' => l10n.navStatement,
        'suppliers' => l10n.navSuppliers,
        'invoices' => l10n.navInvoices,
        'materials' => l10n.navMaterials,
        'payments' => l10n.navPayments,
        'cash' => l10n.navCash,
        'categories' => l10n.navCategories,
        'settings' => l10n.navSettings,
        _ => l10n.navSales,
      };

  @override
  Widget build(BuildContext context) {
    if (routeId == 'sales') {
      return DakhlSalesExample(
        ticketPresentation: ticketPresentation,
        onTicketChanged: onTicketChanged,
        searchFocusNode: searchFocusNode,
        onCheckout: onCheckout,
      );
    }
    if (routeId == 'invoices') {
      return _InvoiceExample(
        formDraft: formDraft,
        onFormChanged: onFormChanged,
        onFormDiscard: onFormDiscard,
      );
    }
    return LayoutBuilder(
      builder: (context, c) => SingleChildScrollView(
        padding: EdgeInsets.all(DakhlTokens.gutter(c.maxWidth)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                labelFor(l10nOf(context), routeId),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            const SizedBox(height: 20),
            const DakhlEmptyState(),
          ],
        ),
      ),
    );
  }
}

class DakhlProductCard extends StatelessWidget {
  const DakhlProductCard({super.key, required this.item, this.onAdd});
  final DakhlCatalogItem item;
  final VoidCallback? onAdd;
  @override
  Widget build(BuildContext context) {
    final l10n = l10nOf(context);
    final name = phase01FixtureDisplay(l10n, item.name);
    return DakhlPanel(
      padding: const EdgeInsets.all(8),
      radius: 12,
      borderColor: const Color(0xFFE9E8DF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: AspectRatio(
                  aspectRatio: 1.65,
                  child: Image.asset(
                    item.photoAsset,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  ),
                ),
              ),
              PositionedDirectional(
                end: 2,
                top: 2,
                child: Tooltip(
                  message: l10n.salesAddItem(name),
                  excludeFromSemantics: true,
                  child: Semantics(
                    label: l10n.salesAddItem(name),
                    button: true,
                    enabled: onAdd != null,
                    onTap: onAdd,
                    child: ExcludeSemantics(
                      child: SizedBox.square(
                        dimension: 44,
                        child: DakhlButton(
                          label: '',
                          icon: DakhlIconKind.plus,
                          kind: DakhlButtonKind.primary,
                          onPressed: onAdd,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            phase01FixtureDisplay(l10n, item.category),
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(fontSize: 11),
          ),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 6,
            children: [
              Text(
                item.price,
                textDirection: TextDirection.ltr,
                style: DakhlTokens.numberStyle.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: DakhlTokens.green,
                ),
              ),
              Text(
                l10n.currencyCode,
                style: const TextStyle(color: DakhlTokens.green),
              ),
            ],
          ),
          Text(
            phase01FixtureDisplay(l10n, item.stockCaption),
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(fontSize: 10),
          ),
        ],
      ),
    );
  }
}

/// A bounded session presentation example. Quantity edits emit strings only;
/// fixed fixture amounts deliberately never recalculate or post a transaction.
class DakhlSalesExample extends StatefulWidget {
  const DakhlSalesExample({
    super.key,
    this.ticketPresentation = const {},
    this.onTicketChanged,
    this.searchFocusNode,
    this.onCheckout,
  });
  final FocusNode? searchFocusNode;
  final VoidCallback? onCheckout;
  final Map<String, String> ticketPresentation;
  final ValueChanged<Map<String, String>>? onTicketChanged;
  @override
  State<DakhlSalesExample> createState() => _DakhlSalesExampleState();
}

class _DakhlSalesExampleState extends State<DakhlSalesExample> {
  String _query = '', _category = 'كل الأصناف';
  final _localSearchFocus = FocusNode(debugLabel: 'catalog-search');
  FocusNode get _searchFocus => widget.searchFocusNode ?? _localSearchFocus;
  @override
  void dispose() {
    _localSearchFocus.dispose();
    super.dispose();
  }

  late Map<String, String> _ticket;
  @override
  void initState() {
    super.initState();
    _ticket = {...widget.ticketPresentation};
  }

  @override
  void didUpdateWidget(DakhlSalesExample oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.ticketPresentation != widget.ticketPresentation) {
      _ticket = {...widget.ticketPresentation};
    }
  }

  void _change(String key, String value) {
    setState(() => _ticket[key] = value);
    widget.onTicketChanged?.call(Map.unmodifiable(_ticket));
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final l10n = l10nOf(context);
      final gutter = DakhlTokens.gutter(c.maxWidth);
      final stack =
          c.maxWidth <= 760 ||
          MediaQuery.textScalerOf(context).scale(16) >= 25.6;
      final catalog = _catalog();
      final bill = _bill();
      return CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyK, control: true):
              _searchFocus.requestFocus,
          const SingleActivator(LogicalKeyboardKey.keyK, meta: true):
              _searchFocus.requestFocus,
          const SingleActivator(LogicalKeyboardKey.enter, control: true):
              widget.onCheckout ??
              () => showDakhlToast(context, l10n.demoSalesToastNotRecorded),
          const SingleActivator(LogicalKeyboardKey.enter, meta: true):
              widget.onCheckout ??
              () => showDakhlToast(context, l10n.demoSalesToastNotRecorded),
        },
        child: ColoredBox(
          color: const Color(0xFFF7F6F0),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(gutter),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.salesBreadcrumb,
                          style: const TextStyle(color: DakhlTokens.muted),
                        ),
                        Semantics(
                          header: true,
                          child: Text(
                            l10n.salesTitle,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        DakhlBadge(l10n.demoSalesStatusBadge),
                        DakhlButton(
                          label: l10n.demoSalesHeldButton,
                          onPressed: () =>
                              showDakhlToast(context, l10n.demoSalesHeldToast),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                DakhlStatus(message: l10n.demoSalesRecoveredDraft),
                const SizedBox(height: 16),
                if (stack) ...[
                  catalog,
                  const SizedBox(height: 16),
                  bill,
                ] else
                  Row(
                    textDirection: TextDirection.ltr,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: catalog),
                      const SizedBox(width: 20),
                      SizedBox(
                        width: c.maxWidth <= 1100
                            ? (c.maxWidth * .34).clamp(300, 380)
                            : 380,
                        child: bill,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );
  Widget _catalog() {
    final l10n = l10nOf(context);
    return Column(
      key: const ValueKey('sales-catalog'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final category in [
              'كل الأصناف',
              'المشاوي',
              'الدجاج',
              'الدليمية',
              'الإضافات',
              'المشروبات',
            ])
              Semantics(
                selected: _category == category,
                child: DakhlButton(
                  label: phase01FixtureDisplay(l10n, category),
                  backgroundColor: const Color(0xFF078657),
                  kind: _category == category
                      ? DakhlButtonKind.primary
                      : DakhlButtonKind.secondary,
                  onPressed: () => setState(() => _category = category),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        DakhlField(
          label: l10n.salesSearchLabel,
          focusNode: _searchFocus,
          onChanged: (value) => setState(() => _query = value),
        ),
        LayoutBuilder(
          builder: (context, c) {
            final large = MediaQuery.textScalerOf(context).scale(16) >= 25.6;
            final columns = large ? 1 : (c.maxWidth / 160).floor().clamp(1, 6);
            final width = (c.maxWidth - (columns - 1) * 10) / columns;
            final items = phase01CatalogFixture
                .where(
                  (item) =>
                      (_category == 'كل الأصناف' ||
                          item.category == _category) &&
                      _matches(l10n, item),
                )
                .toList();
            if (items.isEmpty) return const DakhlEmptyState();
            return Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final item in items)
                  SizedBox(
                    width: width,
                    child: DakhlProductCard(
                      item: item,
                      onAdd: () {
                        _change('selectedItem', item.id);
                        showDakhlToast(
                          context,
                          l10n.demoSalesSelectedToast(
                            phase01FixtureDisplay(l10n, item.name),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 8),
        Text(
          l10n.demoSalesPhotoAttribution,
          style: const TextStyle(color: DakhlTokens.muted, fontSize: 14),
        ),
      ],
    );
  }

  bool _matches(AppLocalizations l10n, DakhlCatalogItem item) {
    if (item.name.contains(_query)) return true;
    final query = _query.trim().toLowerCase();
    return phase01FixtureDisplay(l10n, item.name).toLowerCase().contains(query);
  }

  Widget _bill() {
    final l10n = l10nOf(context);
    return DakhlPanel(
      key: const ValueKey('sales-bill'),
      padding: const EdgeInsets.all(14),
      radius: 14,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text(
                l10n.salesOrderDetailsTitle,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontSize: 17),
              ),
              DakhlBadge(l10n.demoSalesBadgeTwoItems),
            ],
          ),
          const Divider(),
          _billLine(l10n.photoBeefKebab, '24,000', '2', 'beefQty'),
          const Divider(),
          _billLine(l10n.photoRedRice, '2,000', '1', 'riceQty'),
          const SizedBox(height: 16),
          _AmountLine(label: l10n.demoSalesSubtotalLabel, amount: '26,000'),
          const SizedBox(height: 16),
          DakhlSelect<String>(
            label: l10n.salesOrderType,
            compact: true,
            value: _ticket['orderType'] ?? 'صالة',
            items: [
              for (final value in ['صالة', 'سفري'])
                DropdownMenuItem(
                  value: value,
                  child: Text(l10n.displayOrderType(value)),
                ),
            ],
            onChanged: (value) => _change('orderType', value ?? 'صالة'),
          ),
          DakhlField(
            label: l10n.salesSaleDate,
            compact: true,
            kind: DakhlFieldKind.date,
            value: _ticket['date'] ?? '2026/10/27',
            onChanged: (v) => _change('date', v),
          ),
          DakhlField(
            label: l10n.salesDiscountIqd,
            compact: true,
            kind: DakhlFieldKind.money,
            value: _ticket['discount'] ?? '1,000',
            onChanged: (v) => _change('discount', v),
          ),
          const Divider(),
          _AmountLine(
            label: l10n.demoSalesTotalLabel,
            amount: '25,000',
            prominent: true,
          ),
          Text(
            l10n.demoSalesCurrencyLabel,
            style: const TextStyle(color: DakhlTokens.muted, fontSize: 14),
          ),
          const SizedBox(height: 14),
          DakhlButton(
            label: l10n.salesConfirmCashSale,
            backgroundColor: const Color(0xFF078657),
            icon: DakhlIconKind.check,
            kind: DakhlButtonKind.primary,
            onPressed:
                widget.onCheckout ??
                () => showDakhlToast(context, l10n.demoSalesToastNotRecorded),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _billLine(String label, String amount, String initial, String id) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 5),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 8,
              children: [
                SizedBox(
                  width: 170,
                  child: DakhlQuantityControl(
                    label: l10nOf(context).salesItemQuantityLabel(label),
                    showLabel: false,
                    value: _ticket[id] ?? initial,
                    onChanged: (value) => _change(id, value),
                    onStep: widget.onTicketChanged == null
                        ? null
                        : (step) => _change('quantityIntent', '$id:$step'),
                  ),
                ),
                Text(
                  amount,
                  textDirection: TextDirection.ltr,
                  style: DakhlTokens.numberStyle.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
}

class _AmountLine extends StatelessWidget {
  const _AmountLine({
    required this.label,
    required this.amount,
    this.prominent = false,
  });
  final String label, amount;
  final bool prominent;
  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.spaceBetween,
    crossAxisAlignment: WrapCrossAlignment.center,
    spacing: 12,
    children: [
      Text(label),
      Text(
        amount,
        textDirection: TextDirection.ltr,
        style: DakhlTokens.numberStyle.copyWith(
          fontSize: prominent ? 26 : 16,
          fontWeight: FontWeight.w600,
          color: DakhlTokens.green,
        ),
      ),
    ],
  );
}

class _InvoiceExample extends StatelessWidget {
  const _InvoiceExample({
    required this.formDraft,
    this.onFormChanged,
    this.onFormDiscard,
  });
  final Map<String, String> formDraft;
  final ValueChanged<Map<String, String>>? onFormChanged;
  final VoidCallback? onFormDiscard;
  Future<void> _open(BuildContext context) async {
    final draft = <String, String>{...formDraft};
    var dirty = false;
    Future<bool> dismiss() async {
      if (!dirty) return true;
      final discard = await showDakhlDiscardDialog(context);
      if (discard) {
        onFormDiscard?.call();
      }
      return discard;
    }

    final l10n = l10nOf(context);
    await showDakhlDialog<void>(
      context: context,
      title: l10n.partiesInvoiceNewTitle,
      subtitle: l10n.demoInvoiceSubtitle,
      wide: true,
      canDismiss: dismiss,
      body: DakhlInvoiceForm(
        values: draft,
        onChanged: (key, value) {
          draft[key] = value;
          dirty = true;
          onFormChanged?.call(Map.unmodifiable(draft));
        },
      ),
      actions: [
        Builder(
          builder: (dialogContext) => DakhlButton(
            label: l10n.partiesInvoiceSaveWithPay,
            kind: DakhlButtonKind.primary,
            onPressed: () =>
                showDakhlToast(context, l10n.demoInvoiceToastNotSaved),
          ),
        ),
        Builder(
          builder: (dialogContext) => DakhlButton(
            label: l10n.actionCancel,
            onPressed: () async {
              if (await dismiss() && dialogContext.mounted) {
                Navigator.of(dialogContext).pop();
              }
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) => SingleChildScrollView(
      padding: EdgeInsets.all(DakhlTokens.gutter(c.maxWidth)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 12,
            children: [
              Semantics(
                header: true,
                child: Text(
                  l10nOf(context).navInvoices,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              DakhlButton(
                label: l10nOf(context).partiesNewInvoice,
                icon: DakhlIconKind.plus,
                kind: DakhlButtonKind.primary,
                onPressed: () => _open(context),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const DakhlEmptyState(),
        ],
      ),
    ),
  );
}

class DakhlInvoiceForm extends StatelessWidget {
  const DakhlInvoiceForm({
    super.key,
    required this.values,
    required this.onChanged,
    this.errors = const {},
    this.enabled = true,
  });
  final Map<String, String> values, errors;
  final void Function(String field, String value) onChanged;
  final bool enabled;
  Widget _field(
    String id,
    String label, {
    DakhlFieldKind kind = DakhlFieldKind.text,
    String? fallback,
    String? hint,
  }) => DakhlField(
    key: ValueKey(id),
    label: label,
    kind: kind,
    initialValue: values[id] ?? fallback,
    hintText: hint,
    errorText: errors[id],
    enabled: enabled,
    onChanged: (value) => onChanged(id, value),
  );
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final l10n = l10nOf(context);
      final stack = DakhlTokens.stacked(context, c.maxWidth);
      Widget row(List<Widget> fields) => stack
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: fields,
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < fields.length; i++) ...[
                  if (i > 0) const SizedBox(width: 14),
                  Expanded(child: fields[i]),
                ],
              ],
            );
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          row([
            _field(
              'supplier',
              l10n.partiesSupplierLabel,
              fallback: l10n.demoInvoiceDefaultSupplier,
            ),
            _field('number', l10n.partiesInvoiceNumberLabel),
            _field(
              'date',
              l10n.partiesInvoiceDateLabel,
              kind: DakhlFieldKind.date,
              fallback: '2026/10/27',
            ),
          ]),
          const Divider(),
          const SizedBox(height: 14),
          Semantics(
            header: true,
            child: Text(
              l10n.partiesInvoiceLinesTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: 12),
          _field(
            'material',
            l10n.reportInvoiceColMaterial,
            hint: l10n.demoInvoiceMaterialHint,
          ),
          row([
            _field(
              'price',
              l10n.demoInvoicePiecePrice,
              kind: DakhlFieldKind.money,
            ),
            _field(
              'quantity',
              l10n.galleryQuantityLabel,
              kind: DakhlFieldKind.quantity,
              fallback: '0',
            ),
          ]),
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(l10n.partiesCartonSectionTitle),
            children: [
              row([
                _field(
                  'cartons',
                  l10n.demoInvoiceCartonCount,
                  kind: DakhlFieldKind.quantity,
                  fallback: '0',
                ),
                _field(
                  'cartonPrice',
                  l10n.demoInvoiceCartonPrice,
                  kind: DakhlFieldKind.money,
                  fallback: '0',
                ),
                _field(
                  'unit',
                  l10n.partiesMaterialUnitLabel,
                  fallback: l10n.commonPiece,
                ),
              ]),
            ],
          ),
          const SizedBox(height: 16),
          _field('note', l10n.commonNote, hint: l10n.demoInvoiceNoteHint),
          const Divider(),
          _AmountLine(label: l10n.demoInvoiceTotalLabel, amount: '0'),
          _AmountLine(
            label: l10n.demoInvoicePreviousBalance,
            amount: '137,500',
          ),
        ],
      );
    },
  );
}
