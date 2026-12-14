import 'dart:convert';
import 'dart:ui' show Locale;

/// Device-local language selection. Account records and financial data stay
/// outside this payload; Madar stores the opaque snapshot.
final class LocalePreferences {
  LocalePreferences({required String languageCode})
    : languageCode = normalizeLanguageCode(languageCode);

  factory LocalePreferences.defaults() =>
      LocalePreferences(languageCode: defaultLanguageCode);

  static const namespace = 'dakhl_restaurant.locale.v1';
  static const schemaVersion = 1;
  static const defaultLanguageCode = 'en';
  static const supportedLanguageCodes = <String>['en', 'ar'];

  final String languageCode;

  Locale get locale => Locale(languageCode);

  static bool isSupported(String code) => supportedLanguageCodes.contains(code);

  static String normalizeLanguageCode(String code) {
    if (!isSupported(code)) {
      throw const LocalePreferencesFormatException('invalid_preferences');
    }
    return code;
  }

  static LocalePreferences decode(String payload) {
    Object? value;
    try {
      value = jsonDecode(payload);
    } on FormatException {
      throw const LocalePreferencesFormatException('invalid_preferences');
    }
    if (value is! Map<String, dynamic> || value['schemaVersion'] is! int) {
      throw const LocalePreferencesFormatException('invalid_preferences');
    }
    final version = value['schemaVersion'] as int;
    if (version > schemaVersion) {
      throw const LocalePreferencesFormatException(
        'unsupported_preferences_version',
      );
    }
    if (version != schemaVersion ||
        value.length != 2 ||
        value['languageCode'] is! String ||
        !isSupported(value['languageCode'] as String)) {
      throw const LocalePreferencesFormatException('invalid_preferences');
    }
    return LocalePreferences(languageCode: value['languageCode'] as String);
  }

  String encode() => jsonEncode({
    'schemaVersion': schemaVersion,
    'languageCode': languageCode,
  });

  @override
  bool operator ==(Object other) =>
      other is LocalePreferences && languageCode == other.languageCode;

  @override
  int get hashCode => languageCode.hashCode;
}

/// Stable format error classification without leaking raw payload text.
final class LocalePreferencesFormatException implements Exception {
  const LocalePreferencesFormatException(this.code);
  final String code;

  @override
  String toString() => 'LocalePreferencesFormatException($code)';
}
