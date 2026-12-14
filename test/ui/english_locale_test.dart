import 'package:dakhl_restaurant/l10n/l10n.dart';
import 'package:dakhl_restaurant/ui/dakhl_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

final _arabic = RegExp(r'[؀-ۿ]');

Widget englishHost(Widget child) => MaterialApp(
  theme: DakhlTheme.english,
  locale: const Locale('en'),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: Scaffold(body: child),
);

/// Every visible text run, so untranslated Arabic cannot hide in a widget.
List<String> visibleTexts(WidgetTester tester) => [
  for (final r in tester.widgetList<RichText>(find.byType(RichText)))
    r.text.toPlainText(),
];

void main() {
  testWidgets('shell and sales example render natural English LTR', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      englishHost(
        Builder(
          builder: (context) {
            final l10n = l10nOf(context);
            return DakhlShellView(
              routeId: 'sales',
              shortcuts: const ['sales', 'inventory'],
              destinations: [
                for (final id in const ['sales', 'inventory'])
                  DakhlDestination(
                    id: id,
                    label: Phase01RouteSurface.labelFor(l10n, id),
                    group: 'Work',
                  ),
              ],
              onNavigate: (_) {},
              onEditShortcuts: () {},
              onUndo: () {},
              child: const Phase01RouteSurface(routeId: 'sales'),
            );
          },
        ),
      ),
    );
    await tester.pump();

    expect(
      Directionality.of(tester.element(find.byType(DakhlSalesExample))),
      TextDirection.ltr,
    );
    for (final text in [
      'Quick access',
      'Saved on this device',
      'Sales / New Ticket',
      'New Sale',
      'All Items',
      'Beef Kebab',
      'Grills',
      'In stock 18 · In order 2 pcs',
      'Order Details',
      'Confirm Cash Sale',
      'Iraqi Dinar',
    ]) {
      expect(find.text(text), findsWidgets, reason: text);
    }
    expect(find.byTooltip('Undo'), findsOneWidget);
    expect(find.byTooltip('Add Beef Kebab'), findsOneWidget);
    final leaked = visibleTexts(tester).where(_arabic.hasMatch).toList();
    expect(leaked, isEmpty, reason: 'untranslated: $leaked');

    // Category filter keeps working through translated labels.
    await tester.tap(find.widgetWithText(DakhlButton, 'Drinks'));
    await tester.pump();
    expect(find.text('Water'), findsOneWidget);
    expect(find.text('Soft Drink'), findsOneWidget);
    expect(find.text('Chicken Kebab'), findsNothing);

    // English search matches the displayed English item names.
    await tester.tap(find.widgetWithText(DakhlButton, 'All Items'));
    await tester.enterText(
      find.descendant(
        of: find.byWidgetPredicate(
          (w) => w is DakhlField && w.label == 'Search by item name or code...',
        ),
        matching: find.byType(TextFormField),
      ),
      'kebab',
    );
    await tester.pump();
    expect(find.text('Beef Kebab'), findsWidgets);
    expect(find.text('Chicken Kebab'), findsOneWidget);
    expect(find.text('Water'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('placeholder route, invoice form and gallery have no Arabic', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      englishHost(const Phase01RouteSurface(routeId: 'cash')),
    );
    expect(find.text('Cashbox'), findsOneWidget);
    expect(find.text('Nothing to show'), findsOneWidget);

    await tester.pumpWidget(
      englishHost(const Phase01RouteSurface(routeId: 'invoices')),
    );
    await tester.tap(find.widgetWithText(DakhlButton, 'New Invoice'));
    await tester.pumpAndSettle();
    expect(find.text('Invoice Materials'), findsOneWidget);
    expect(find.text('Illustrative Supplier'), findsOneWidget);
    var leaked = visibleTexts(tester).where(_arabic.hasMatch).toList();
    expect(leaked, isEmpty, reason: 'untranslated: $leaked');

    await tester.pumpWidget(englishHost(const Phase01ComponentGallery()));
    await tester.pump();
    expect(find.text('Components & Interaction States'), findsOneWidget);
    leaked = visibleTexts(tester).where(_arabic.hasMatch).toList();
    expect(leaked, isEmpty, reason: 'untranslated: $leaked');
    expect(tester.takeException(), isNull);
  });

  test('English theme defines every text role used by shared components', () {
    final english = DakhlTheme.english.textTheme;
    for (final style in [
      english.bodyLarge,
      english.bodyMedium,
      english.bodySmall,
      english.titleMedium,
      english.titleLarge,
      english.headlineSmall,
      english.headlineMedium,
      english.labelLarge,
    ]) {
      expect(style?.fontFamily, 'Inter');
    }
    expect(
      DakhlTheme.forLocale(const Locale('ar')).textTheme.bodyMedium?.fontFamily,
      'Amiri',
    );
  });
}
