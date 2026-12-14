import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:madar_flutter_adapters/madar_flutter_adapters.dart';

import '../capabilities/capability_contracts.dart';
import '../l10n/l10n.dart';

typedef LoadArabicFont = Future<ByteData> Function();
typedef PdfNativeHandoff = Future<bool> Function(Uint8List bytes);

/// Synthetic PDF only. Always embeds the licensed bundled font, offline.
/// [languageCode] selects the probe labels and direction: Arabic (default)
/// renders RTL with Amiri; English renders LTR with Inter and Amiri fallback
/// so the Arabic synthetic message still has glyphs.
final class OfflineArabicPdf implements PdfCapability {
  OfflineArabicPdf({
    LoadArabicFont? loadFont,
    LoadArabicFont? loadLatinFont,
    PdfNativeHandoff? share,
    PdfNativeHandoff? print,
    this.languageCode = 'ar',
  }) : _loadFont = loadFont ?? (() => rootBundle.load(fontAsset)),
       _loadLatinFont =
           loadLatinFont ?? (() => rootBundle.load(latinFontAsset)),
       _handoff = NativePdfHandoff(
         filename: filename,
         share: share,
         print: print,
       );

  static const fontAsset = 'assets/fonts/Amiri-Regular.ttf';
  static const latinFontAsset = 'assets/fonts/Inter.ttf';
  final String languageCode;
  final LoadArabicFont _loadLatinFont;
  static const filename = 'dakhl_restaurant_phase00_synthetic.pdf';
  final LoadArabicFont _loadFont;
  final PdfHandoffCapability _handoff;

  @override
  Future<CapabilityResult<Uint8List>> generate(SyntheticProbe probe) async {
    if (!probe.isValid) {
      return const CapabilityFailure(
        'invalid_synthetic_input',
        'The synthetic probe is invalid.',
      );
    }
    try {
      final rtl = languageCode == 'ar';
      final l = l10nForCode(languageCode);
      final arabic = pw.Font.ttf(await _loadFont());
      final font = rtl ? arabic : pw.Font.ttf(await _loadLatinFont());
      final fallback = rtl ? const <pw.Font>[] : [arabic];
      final document = pw.Document(
        title: 'Dakhl_Restaurant phase00 synthetic probe',
        author: 'Dakhl_Restaurant development',
      );
      document.addPage(
        pw.Page(
          pageTheme: pw.PageTheme(
            pageFormat: PdfPageFormat.a4,
            theme: pw.ThemeData.withFont(base: font, fontFallback: fallback),
            textDirection: rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr,
            buildBackground: (_) => pw.FullPage(
              ignoreMargins: true,
              child: pw.Container(color: PdfColors.white),
            ),
          ),
          build: (_) => pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                l.reportProbeHeading,
                style: pw.TextStyle(
                  font: font,
                  fontFallback: fallback,
                  fontSize: 20,
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Text(
                probe.message,
                // Arabic runs are shaped only in RTL by the pdf package, so
                // Arabic-script messages stay RTL; other text follows the page.
                textDirection: messageDirection(languageCode, probe.message),
                style: pw.TextStyle(
                  font: font,
                  fontFallback: fallback,
                  fontSize: 18,
                ),
              ),
              pw.Text(
                l.reportProbeSequence(probe.sequence),
                style: pw.TextStyle(
                  font: font,
                  fontFallback: fallback,
                  fontSize: 18,
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Directionality(
                textDirection: pw.TextDirection.ltr,
                child: pw.Text(
                  'Dakhl_Restaurant / Phase 00 / 123',
                  style: pw.TextStyle(font: font),
                ),
              ),
            ],
          ),
        ),
      );
      return CapabilitySuccess(await document.save());
    } on Object {
      return const CapabilityFailure(
        'pdf_generation_failed',
        'Offline PDF generation failed.',
      );
    }
  }

  static final _arabicScript = RegExp(
    '[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]',
  );

  /// Direction of the probe message: RTL for Arabic pages and for any
  /// Arabic-script message (the pdf package shapes Arabic only in RTL);
  /// otherwise LTR.
  @visibleForTesting
  static pw.TextDirection messageDirection(
    String languageCode,
    String message,
  ) => languageCode == 'ar' || _arabicScript.hasMatch(message)
      ? pw.TextDirection.rtl
      : pw.TextDirection.ltr;

  @override
  Future<CapabilityResult<void>> share(Uint8List bytes) =>
      _handoff.share(bytes);

  @override
  Future<CapabilityResult<void>> print(Uint8List bytes) =>
      _handoff.print(bytes);
}
