import 'dart:convert';
import 'dart:io';

import 'package:dakhl_restaurant/accounting/daily_cash_queries.dart';
import 'package:dakhl_restaurant/accounts/account_document.dart';
import 'package:dakhl_restaurant/accounts/accounts_repository.dart';
import 'package:dakhl_restaurant/accounts/legacy_account_codec.dart';
import 'package:dakhl_restaurant/capabilities/capability_contracts.dart'
    show SyntheticProbe;
import 'package:dakhl_restaurant/l10n/l10n.dart';
import 'package:dakhl_restaurant/platform/offline_arabic_pdf.dart';
import 'package:dakhl_restaurant/reports/reports_surface.dart';
import 'package:dakhl_restaurant/reports/reports_view_model.dart';
import 'package:dakhl_restaurant/reports/restaurant_report.dart';
import 'package:dakhl_restaurant/reports/restaurant_report_pdf.dart';
import 'package:dakhl_restaurant/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:madar_application/madar_application.dart';

import '../accounts/accounts_view_model_test.dart' show FixtureStore;

final _arabic = RegExp('[؀-ۿ]');

AccountDocument _fixture() => const LegacyAccountCodec().decodeJson(
  (jsonDecode(
    File('test/fixtures/legacy/report_account.json').readAsStringSync(),
  ) as Map).cast<String, Object?>(),
);

List<RestaurantReport> _all(RestaurantReportComposer c) => [
  c.daily('2026-10-04'),
  c.invoice('invoice'),
  c.sale('sale'),
  c.sales(),
  c.statement(source: SpendingSource.cash),
  c.cash(),
  c.payment('payment'),
];

Future<ByteData> _asset(String path) async =>
    ByteData.sublistView(await File(path).readAsBytes());

void main() {
  test(
    'English composer localizes labels and keeps record values unchanged',
    () {
      final document = _fixture();
      final before = jsonEncode(document.toJson());
      final reports = _all(
        RestaurantReportComposer(
          document,
          compareText: (a, b) => a.compareTo(b),
          l10n: AppLocalizationsEn(),
        ),
      );
      expect(reports.map((r) => r.languageCode).toSet(), {'en'});
      expect(reports.every((r) => !r.isRtl), isTrue);
      expect(reports.map((r) => r.title).toList(), [
        'Daily Expense Report',
        startsWith('Invoice '),
        startsWith('Sale Receipt '),
        'Sales Summary',
        'Expense Statement',
        'Cashbox Statement',
        'Payment Receipt',
      ]);
      for (final report in reports) {
        // Titles may embed the stored record number (Arabic-Indic digits).
        expect(
          report.title.replaceAll(report.reference, ''),
          isNot(contains(_arabic)),
          reason: '${report.kind}',
        );
        for (final section in report.sections) {
          expect(section.title, isNot(contains(_arabic)));
          for (final header in section.headers) {
            expect(header, isNot(contains(_arabic)), reason: '${report.kind}');
          }
          // Fact labels (first column) are app text; values may be record data.
          if (section.title.isEmpty) {
            expect(section.headers, ['Item', 'Value']);
            for (final row in section.rows) {
              expect(row.first, isNot(contains(_arabic)));
            }
          }
        }
      }
      Iterable<String> cells(RestaurantReport report) => report.sections
          .where((s) => s.title.isNotEmpty)
          .expand((s) => s.rows)
          .expand((r) => r);
      // Built-in category and order type in table rows are display-translated.
      expect(cells(reports[0]), contains('Samoon'));
      expect(cells(reports[3]), contains('Dine-in'));
      // Derived supplier-payment notes use English labels around stored data.
      const paymentNote =
          'Payment to مورد تجريبي · Invoice ٠٠١٢ · Debt 10000 IQD'
          ' · القائمة كاملة وجزء من الديون';
      expect(cells(reports[0]), contains(paymentNote));
      expect(cells(reports[4]), contains(paymentNote));
      for (final report in reports) {
        expect(cells(report), isNot(contains(startsWith('تسديد'))));
      }
      final statementFacts = reports[4].sections.first.rows;
      expect(statementFacts.singleWhere((r) => r[0] == 'Daily Share')[1], '0');
      expect(statementFacts.singleWhere((r) => r[0] == 'Source')[1], 'Cashbox');
      // Stored supplier name is copied verbatim, not translated.
      final invoiceFacts = reports[1].sections.first.rows;
      expect(
        invoiceFacts.singleWhere((r) => r[0] == 'Supplier')[1],
        'مورد تجريبي',
      );
      expect(jsonEncode(document.toJson()), before);
    },
  );

  test('composer without l10n keeps the original Arabic report text', () {
    final report = RestaurantReportComposer(
      _fixture(),
      compareText: (a, b) => a.compareTo(b),
    ).daily('2026-10-04');
    expect(report.languageCode, 'ar');
    expect(report.isRtl, isTrue);
    expect(report.title, 'فاتورة المصاريف اليومية');
    expect(report.sections.first.headers, ['البيان', 'القيمة']);
    expect(report.sections[1].title, 'مصاريف الرصيد اليومي');
  });

  test(
    'English PDF embeds Inter with Amiri fallback; Arabic PDF loads only Amiri',
    () async {
      final document = _fixture();
      var latinLoads = 0;
      final pdf = RestaurantReportPdf(
        loadFont: () => _asset('assets/fonts/Amiri-Regular.ttf'),
        loadLatinFont: () {
          latinLoads++;
          return _asset('assets/fonts/Inter.ttf');
        },
      );
      for (final report in _all(
        RestaurantReportComposer(
          document,
          compareText: (a, b) => a.compareTo(b),
          l10n: AppLocalizationsEn(),
        ),
      )) {
        final result = await pdf.generate(report);
        expect(
          result,
          isA<CapabilitySuccess<Uint8List>>(),
          reason: '${report.kind}',
        );
        final bytes = (result as CapabilitySuccess<Uint8List>).value;
        expect(ascii.decode(bytes.take(5).toList()), '%PDF-');
        final source = latin1.decode(bytes);
        expect(source, contains('Inter'), reason: '${report.kind}');
      }
      expect(latinLoads, 7);
      final arabic = await pdf.generate(
        RestaurantReportComposer(
          document,
          compareText: (a, b) => a.compareTo(b),
        ).daily('2026-10-04'),
      );
      expect(arabic, isA<CapabilitySuccess<Uint8List>>());
      expect(latinLoads, 7);
    },
  );

  test('English PDF fails closed when the Latin font is unavailable', () async {
    final pdf = RestaurantReportPdf(
      loadFont: () => _asset('assets/fonts/Amiri-Regular.ttf'),
      loadLatinFont: () async => throw StateError('missing font'),
    );
    final report = RestaurantReportComposer(
      _fixture(),
      compareText: (a, b) => a.compareTo(b),
      l10n: AppLocalizationsEn(),
    ).cash();
    expect(await pdf.generate(report), isA<CapabilityFailure<Uint8List>>());
  });

  test(
    'offline probe PDF renders English LTR with the Arabic fallback',
    () async {
      final probe = OfflineArabicPdf(
        languageCode: 'en',
        loadFont: () => _asset('assets/fonts/Amiri-Regular.ttf'),
        loadLatinFont: () => _asset('assets/fonts/Inter.ttf'),
      );
      final result = await probe.generate(SyntheticProbe.specimen);
      expect(result, isA<CapabilitySuccess<Uint8List>>());
      final source = latin1.decode(
        (result as CapabilitySuccess<Uint8List>).value,
      );
      expect(source, contains('Inter'));
      expect(source, contains('Amiri'));
    },
  );

  testWidgets(
    'statement surface renders English under the English app locale',
    (tester) async {
      tester.view.physicalSize = const Size(1300, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final repository = AccountsRepository(store: FixtureStore());
      await tester.runAsync(() async {
        await repository.open();
        await repository.save(const LegacyAccountCodec().empty());
      });
      final document = _fixture();
      final model = ReportsViewModel(
        repository,
        compareText: (a, b) => a.compareTo(b),
        readAccount: () => document,
      );
      addTearDown(model.dispose);
      // An empty period keeps the shared panel's ListTile rows out of this
      // copy check; row rendering is covered by the reports widget suites.
      expect(
        model.setFilter(from: '1999-01-01', to: '1999-01-31'),
        isA<CapabilitySuccess<void>>(),
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: DakhlTheme.forLocale(const Locale('en')),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ReportsSurface(model: model, selectedDate: '2026-10-04'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        Directionality.of(tester.element(find.byType(ReportsSurface))),
        TextDirection.ltr,
      );
      for (final text in [
        'Account Statement',
        'Filter Statement',
        'Apply Filter',
        'Top Spending by Category',
        'Movement Details',
        'No expenses recorded in this period.',
        'No expenses recorded in this view.',
        'Export This View as PDF',
      ]) {
        expect(find.text(text), findsOneWidget, reason: text);
      }
      expect(find.text('كشف الحساب'), findsNothing);
      expect(find.textContaining(' د.ع'), findsNothing);
      expect(find.textContaining('IQD'), findsWidgets);
    },
  );

  testWidgets('statement rows show English supplier-payment notes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1300, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repository = AccountsRepository(store: FixtureStore());
    await tester.runAsync(() async {
      await repository.open();
      await repository.save(const LegacyAccountCodec().empty());
    });
    final document = _fixture();
    final before = jsonEncode(document.toJson());
    final model = ReportsViewModel(
      repository,
      compareText: (a, b) => a.compareTo(b),
      readAccount: () => document,
    );
    addTearDown(model.dispose);
    expect(
      model.setFilter(from: '1999-01-01', to: '1999-01-31'),
      isA<CapabilitySuccess<void>>(),
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: DakhlTheme.forLocale(const Locale('en')),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ReportsSurface(model: model, selectedDate: '2026-10-04'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // The surface hands the active language's labels to the model. Rows are
    // read after unmounting: rendering ListTile rows here is covered by the
    // reports widget suites.
    await tester.pumpWidget(const SizedBox());
    expect(
      model.setFilter(from: '2026-10-04', to: '2026-10-04'),
      isA<CapabilitySuccess<void>>(),
    );
    final notes = model.pageRows.map((r) => '${r['note']}').toList();
    expect(notes, contains(startsWith('Payment to مورد تجريبي · Invoice ')));
    expect(notes, isNot(contains(startsWith('تسديد'))));
    expect(jsonEncode(document.toJson()), before);
  });
}
