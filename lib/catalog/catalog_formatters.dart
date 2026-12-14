import 'dart:math';

import 'package:madar_domain/madar_domain.dart';

import '../l10n/l10n.dart';

/// Formatting and parsing helpers for catalog and inventory presentation.
abstract final class CatalogFormatters {
  static final BigInt maxMovementLimit = BigInt.from(1000000000000);

  static String formatPrice(int price) {
    final sign = price < 0 ? '-' : '';
    final absStr = price.abs().toString();
    final buffer = StringBuffer();
    final len = absStr.length;
    for (var i = 0; i < len; i++) {
      if (i > 0 && (len - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(absStr[i]);
    }
    return '$sign$buffer';
  }

  static String formatQuantity(BigInt units) {
    final decimal = ExactDecimal.fromUnits(units, 3);
    final str = decimal.toString();
    if (str.endsWith('.000')) {
      return str.substring(0, str.length - 4);
    }
    if (str.endsWith('00')) {
      return str.substring(0, str.length - 2);
    }
    if (str.endsWith('0')) {
      return str.substring(0, str.length - 1);
    }
    return str;
  }

  static BigInt parseQuantity(
    String input, {
    bool signed = false,
    bool positive = false,
  }) => ExactDecimal.parse(
    input.trim(),
    scale: 3,
    maxAbsUnits: maxMovementLimit,
    signed: signed,
    positive: positive,
    normalizeDigits: true,
    allowGrouping: true,
    allowArabicDecimal: true,
    allowExponent: true,
  ).units;

  static DateOnly parseDate(String input) =>
      DateOnly.parse(input.trim(), minimumYear: 1000, maximumYear: 9999);

  static DateOnly today() {
    final now = DateTime.now();
    final y = now.year.toString().padLeft(4, '0');
    final m = now.month.toString().padLeft(2, '0');
    final d = now.day.toString().padLeft(2, '0');
    return DateOnly.parse('$y-$m-$d', minimumYear: 1000, maximumYear: 9999);
  }

  static String generateId(String prefix) {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
  }

  static String currentIsoTimestamp() =>
      DateTime.now().toUtc().toIso8601String();

  /// Canonical stored default unit. Persisted data is language-independent:
  /// the Arabic value is always stored and only localized for display.
  static const String canonicalUnit = 'قطعة';

  /// Canonical stored note for opening-stock movements (see [canonicalUnit]).
  static const String canonicalOpeningNote = 'كمية افتتاحية';

  /// Display text for a stored product [unit]; only the canonical default
  /// unit is translated, user-entered units are shown unchanged.
  static String displayUnit(String unit, AppLocalizations l10n) =>
      unit == canonicalUnit ? l10n.commonPiece : unit;

  /// Maps a unit typed in a form back to its stored form: the localized
  /// default ([AppLocalizations.commonPiece]), ignoring surrounding spaces,
  /// persists [canonicalUnit]; anything else is returned unchanged (callers
  /// trim on save, so keystroke-level input is never rewritten mid-typing).
  static String storedUnit(String input, AppLocalizations l10n) =>
      input.trim() == l10n.commonPiece ? canonicalUnit : input;

  /// Display text for a stored stock-movement [note]; only the canonical
  /// opening-stock note is translated. A user-typed note that exactly equals
  /// that canonical text is translated too (accepted: same meaning).
  static String displayStockNote(String note, AppLocalizations l10n) =>
      note == canonicalOpeningNote ? l10n.productOpeningNoteDefault : note;

  /// Localized message for a catalog/inventory failure [code].
  static String errorMessage(String? code, AppLocalizations t) {
    return switch (code) {
      'missing_product' => t.catalogErrMissingProduct,
      'duplicate_product' => t.catalogErrDuplicateProduct,
      'stale_revision' => t.catalogErrStaleRevision,
      'busy' => t.catalogErrBusy,
      'disposed' => t.catalogErrDisposed,
      'invalid_opening_stock' => t.catalogErrInvalidOpening,
      'missing_stock_entry' => t.catalogErrMissingStockEntry,
      'invalid_stock_reversal' => t.catalogErrInvalidReversal,
      'invalid_stock_quantity' ||
      'invalid_decimal' ||
      'out_of_range' ||
      'invalid_precision' ||
      'invalid_sign' => t.catalogErrInvalidQuantity,
      'insufficient_stock' => t.catalogErrInsufficientStock,
      'commit_unknown' => t.catalogErrCommitUnknown,
      'invalid_photo' => t.catalogErrInvalidPhoto,
      'required_name' => t.catalogErrRequiredName,
      'required_reason' => t.catalogErrRequiredReason,
      'zero_quantity' => t.catalogErrZeroQuantity,
      _ => t.catalogErrGeneric,
    };
  }
}
