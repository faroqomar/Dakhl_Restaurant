import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:madar_application/madar_application.dart';
import 'package:dakhl_restaurant/l10n/l10n.dart';
import 'package:dakhl_restaurant/reports/saved_report_pdf_viewer.dart';

class Raster implements PdfRasterCapability {
  final calls = <int>[];
  final pending = <Completer<CapabilityResult<Uint8List>>>[];
  @override
  Future<CapabilityResult<Uint8List>> rasterizePage(
    Uint8List bytes, {
    required int page,
    double dpi = 96,
  }) {
    calls.add(page);
    expect(bytes, Uint8List.fromList([37, 80, 68, 70, 45]));
    bytes[0] = 0;
    final result = Completer<CapabilityResult<Uint8List>>();
    pending.add(result);
    return result.future;
  }
}

void main() {
  testWidgets(
    'pending page rendering excludes repeated paging and preserves source bytes',
    (tester) async {
      final raster = Raster();
      final bytes = Uint8List.fromList([37, 80, 68, 70, 45]);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SavedReportPdfViewer(
            title: 'Saved report',
            bytes: bytes,
            raster: raster,
          ),
        ),
      );
      expect(raster.calls, [0]);
      for (var i = 0; i < 4; i++) {
        await tester.tap(find.text('الصفحة التالية'));
        await tester.pump();
      }
      expect(raster.calls, [0]);
      expect(bytes[0], 37);
      raster.pending[0].complete(
        const CapabilityFailure('page_unavailable', 'Unavailable'),
      );
      await tester.pumpAndSettle();
      expect(find.text('لا توجد صفحة بهذا الرقم.'), findsOneWidget);
      await tester.tap(find.text('الصفحة التالية'));
      await tester.pump();
      expect(raster.calls, [0, 1]);
      await tester.pumpWidget(const SizedBox.shrink());
      raster.pending[1].complete(
        const CapabilityFailure('page_unavailable', 'Unavailable'),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('viewer chrome follows the English app locale', (tester) async {
    final raster = Raster();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: SavedReportPdfViewer(
          title: 'Saved report',
          bytes: Uint8List.fromList([37, 80, 68, 70, 45]),
          raster: raster,
        ),
      ),
    );
    expect(find.text('Page 1'), findsOneWidget);
    expect(find.text('Next page'), findsOneWidget);
    expect(find.text('Previous page'), findsOneWidget);
    raster.pending[0].complete(
      const CapabilityFailure('render_failed', 'Unavailable'),
    );
    await tester.pumpAndSettle();
    expect(find.text('Could not open report page. Try again.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(find.textContaining(RegExp('[\u0600-\u06FF]')), findsNothing);
  });
}
