import 'package:flutter/services.dart';
import 'package:madar_application/madar_application.dart';
import 'package:madar_flutter_adapters/madar_flutter_adapters.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../l10n/l10n.dart';
import 'restaurant_report.dart';

typedef ReportFontLoader = Future<ByteData> Function();

final _arabicScript = RegExp(
  r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]',
);

/// Offline consumer composition with the bundled licensed fonts. Arabic reports
/// render RTL with Amiri; English reports render LTR with Inter and keep Amiri
/// as a glyph fallback for Arabic record values (names, notes). Native
/// transfer/printing stays in Madar and has no account/posting dependency.
final class RestaurantReportPdf {
  RestaurantReportPdf({
    ReportFontLoader? loadFont,
    ReportFontLoader? loadLatinFont,
  }) : _loadFont = loadFont ?? (() => rootBundle.load(arabicFontAsset)),
       _loadLatinFont =
           loadLatinFont ?? (() => rootBundle.load(latinFontAsset));
  static const arabicFontAsset = 'assets/fonts/Amiri-Regular.ttf';
  static const latinFontAsset = 'assets/fonts/Inter.ttf';
  final ReportFontLoader _loadFont, _loadLatinFont;

  Future<CapabilityResult<Uint8List>> generate(RestaurantReport report) async {
    try {
      final rtl = report.isRtl;
      final l = l10nForCode(report.languageCode);
      final arabic = pw.Font.ttf(await _loadFont());
      final font = rtl ? arabic : pw.Font.ttf(await _loadLatinFont());
      final fallback = rtl ? const <pw.Font>[] : [arabic];
      final align = rtl ? pw.Alignment.centerRight : pw.Alignment.centerLeft;
      List<T> ordered<T>(List<T> cells) =>
          rtl ? cells.reversed.toList() : cells;
      // The pdf package shapes Arabic only inside RTL runs. English reports can
      // still carry Arabic record values (names, notes); render those runs RTL.
      pw.TextDirection? runDirection(String value) =>
          !rtl && _arabicScript.hasMatch(value) ? pw.TextDirection.rtl : null;
      pw.Widget text(String value, {pw.TextStyle? style}) =>
          pw.Text(value, style: style, textDirection: runDirection(value));
      final cellStyle = pw.TextStyle(
        font: font,
        fontFallback: fallback,
        fontSize: 10,
      );
      Object cell(String value) => runDirection(value) == null
          ? value
          : pw.Text(
              value,
              style: cellStyle,
              textDirection: pw.TextDirection.rtl,
              textAlign: pw.TextAlign.left,
            );
      final pdf = pw.Document(
        title: report.title,
        author: report.identity['name'],
      );
      pdf.addPage(
        pw.MultiPage(
          maxPages: 1000,
          pageTheme: pw.PageTheme(
            pageFormat: PdfPageFormat.a4,
            margin: const pw.EdgeInsets.all(30),
            theme: pw.ThemeData.withFont(
              base: font,
              bold: font,
              fontFallback: fallback,
            ),
            textDirection: rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr,
          ),
          header: (_) => pw.Container(
            margin: const pw.EdgeInsets.only(bottom: 12),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                text(
                  report.identity['name']!.isEmpty
                      ? l.brandName
                      : report.identity['name']!,
                  style: pw.TextStyle(fontSize: 20),
                ),
                if (report.identity['contact']!.isNotEmpty)
                  text(report.identity['contact']!),
                text(report.title, style: pw.TextStyle(fontSize: 17)),
                text('${report.period} · ${report.reference}'),
              ],
            ),
          ),
          footer: (context) => pw.Column(
            children: [
              if (report.identity['footer']!.isNotEmpty)
                text(report.identity['footer']!),
              pw.Directionality(
                textDirection: pw.TextDirection.ltr,
                child: pw.Text(
                  '${context.pageNumber} / ${context.pagesCount}',
                  style: const pw.TextStyle(fontSize: 9),
                ),
              ),
            ],
          ),
          build: (_) => [
            for (final section in report.sections) ...[
              if (section.title.isNotEmpty)
                pw.Padding(
                  padding: const pw.EdgeInsets.only(top: 12, bottom: 6),
                  child: text(section.title, style: pw.TextStyle(fontSize: 15)),
                ),
              if (section.rows.isEmpty) pw.Text(l.reportNoRows),
              if (section.rows.isNotEmpty)
                pw.TableHelper.fromTextArray(
                  headers: ordered(section.headers),
                  data: section.rows
                      .map((r) => ordered(r.map(cell).toList()))
                      .toList(),
                  headerCount: 1,
                  cellAlignment: align,
                  headerAlignment: align,
                  cellStyle: cellStyle,
                  headerStyle: pw.TextStyle(
                    font: font,
                    fontFallback: fallback,
                    fontSize: 10,
                  ),
                  headerDecoration: const pw.BoxDecoration(
                    color: PdfColors.grey200,
                  ),
                  border: pw.TableBorder.all(
                    color: PdfColors.grey300,
                    width: 0.5,
                  ),
                  cellPadding: const pw.EdgeInsets.all(5),
                ),
              pw.SizedBox(height: 10),
            ],
          ],
        ),
      );
      return CapabilitySuccess(await pdf.save());
    } on Object {
      return const CapabilityFailure(
        'pdf_generation_failed',
        'Offline report generation failed.',
      );
    }
  }

  /// Save uses the same immutable bytes that share/print receives. A cancelled
  /// handoff cannot create or repeat a transaction.
  Future<CapabilityResult<void>> save(
    RestaurantReport report,
    Uint8List bytes, {
    FileTransferCapability? transfer,
  }) =>
      (transfer ??
              NativeFileTransfer(
                maxBytes: 20 * 1024 * 1024,
                fileName: report.filename,
                mimeType: 'application/pdf',
                allowedExtensions: const ['pdf'],
              ))
          .save(Uint8List.fromList(bytes));

  Future<CapabilityResult<void>> share(
    RestaurantReport report,
    Uint8List bytes, {
    PdfHandoffCapability? handoff,
  }) => (handoff ?? NativePdfHandoff(filename: report.filename)).share(
    Uint8List.fromList(bytes),
  );

  Future<CapabilityResult<void>> print(
    RestaurantReport report,
    Uint8List bytes, {
    PdfHandoffCapability? handoff,
  }) => (handoff ?? NativePdfHandoff(filename: report.filename)).print(
    Uint8List.fromList(bytes),
  );
}
