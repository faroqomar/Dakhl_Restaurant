import '../l10n/l10n.dart';

/// One app-owned destination. Screen visibility is never authorization.
final class ShellDestination {
  const ShellDestination({
    required this.id,
    required this.label,
    required this.group,
    this._navigationLabel,
  });

  final String id;
  final String label;
  final String group;
  final String? _navigationLabel;
  String get navigationLabel => _navigationLabel ?? label;
}

/// Stable presentation identifiers, distinct from any future business schema.
abstract final class ShellRoutes {
  static const sales = 'sales';
  static const destinations = <ShellDestination>[
    ShellDestination(id: sales, label: 'Sales', group: 'Sales & Inventory'),
    ShellDestination(
      id: 'sale-history',
      label: 'Sales History',
      group: 'Sales & Inventory',
    ),
    ShellDestination(
      id: 'inventory',
      label: 'Inventory',
      group: 'Sales & Inventory',
    ),
    ShellDestination(
      id: 'expenses',
      label: 'Daily Expenses',
      group: 'Accounts',
    ),
    ShellDestination(
      id: 'statement',
      label: 'Account Statement',
      group: 'Accounts',
    ),
    ShellDestination(
      id: 'suppliers',
      label: 'Suppliers',
      group: 'Purchasing & Suppliers',
    ),
    ShellDestination(
      id: 'invoices',
      label: 'Purchase Invoices',
      group: 'Purchasing & Suppliers',
    ),
    ShellDestination(
      id: 'materials',
      label: 'Materials & Prices',
      group: 'Purchasing & Suppliers',
    ),
    ShellDestination(
      id: 'payments',
      label: 'Payments',
      group: 'Purchasing & Suppliers',
    ),
    ShellDestination(id: 'cash', label: 'Cashbox', group: 'Accounts'),
    ShellDestination(
      id: 'categories',
      label: 'Categories',
      group: 'Management',
    ),
    ShellDestination(
      id: 'settings',
      label: 'Settings',
      group: 'Management',
      navigationLabel: 'Settings & Backups',
    ),
  ];

  static const groupOrder = <String>[
    'Sales & Inventory',
    'Purchasing & Suppliers',
    'Accounts',
    'Management',
  ];

  static const defaultShortcuts = <String>[
    sales,
    'inventory',
    'sale-history',
    'expenses',
    'cash',
    'settings',
  ];

  static bool contains(String id) => destinations.any((item) => item.id == id);
  static String normalizeRoute(String id) => contains(id) ? id : sales;
  static String normalizeShortcut(String id) => contains(id) ? id : '';

  static ShellDestination destination(String id) =>
      destinations.firstWhere((item) => item.id == normalizeRoute(id));

  static String labelFor(String id, AppLocalizations l10n) =>
      switch (normalizeRoute(id)) {
        'sales' => l10n.navSales,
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

  static String navigationLabelFor(String id, AppLocalizations l10n) =>
      normalizeRoute(id) == 'settings'
      ? l10n.navSettingsDrawer
      : labelFor(id, l10n);

  static String groupLabelFor(String group, AppLocalizations l10n) =>
      switch (group) {
        'Sales & Inventory' => l10n.navGroupSalesInventory,
        'Purchasing & Suppliers' => l10n.navGroupPurchasing,
        'Accounts' => l10n.navGroupAccounts,
        'Management' => l10n.navGroupManagement,
        _ => group,
      };

  static List<ShellDestination> destinationsFor(AppLocalizations l10n) => [
    for (final group in groupOrder)
      for (final item in destinations.where((item) => item.group == group))
        ShellDestination(
          id: item.id,
          label: labelFor(item.id, l10n),
          group: groupLabelFor(item.group, l10n),
          navigationLabel: navigationLabelFor(item.id, l10n),
        ),
  ];
}
