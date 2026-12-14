import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:madar_application/madar_application.dart';

import 'locale_preferences.dart';

enum LocaleBootstrapState { initializing, ready, protectedReadFailure }

/// Device-local app language controller backed by Madar's opaque preferences
/// port. Never writes defaults during bootstrap and preserves protected state.
final class LocaleViewModel extends ChangeNotifier {
  /// [initialLocale] is the session language used before the first read and
  /// when no preference has been saved; it is never written by bootstrap.
  LocaleViewModel({required this._store, Locale? initialLocale})
    : _fallbackLanguageCode =
          initialLocale != null &&
              LocalePreferences.isSupported(initialLocale.languageCode)
          ? initialLocale.languageCode
          : LocalePreferences.defaultLanguageCode {
    _locale = Locale(_fallbackLanguageCode);
  }

  final LocalPreferencesStore _store;
  final String _fallbackLanguageCode;
  LocaleBootstrapState _bootstrapState = LocaleBootstrapState.initializing;
  late Locale _locale;
  LocalePreferences? _acknowledged;
  LocalePreferences? _pending;
  int? _revision;
  String? _failureCode;
  Future<void> _saveTail = Future<void>.value();
  Future<void>? _initialRead;
  var _saveCount = 0;
  var _readGeneration = 0;
  var _intentGeneration = 0;
  var _firstReadComplete = false;
  var _readInProgress = false;
  var _writeBlocked = false;
  var _disposed = false;

  LocaleBootstrapState get bootstrapState => _bootstrapState;
  Locale get locale => _locale;
  String get languageCode => _locale.languageCode;
  bool get isRtl => _locale.languageCode == 'ar';
  int? get revision => _revision;
  String? get failureCode => _failureCode;
  bool get busy => !_firstReadComplete || _readInProgress || _saveCount > 0;
  bool get hasUnsavedLocale =>
      _pending != null ||
      (_acknowledged != null &&
          _acknowledged!.languageCode != _locale.languageCode);

  /// Starts the single bootstrap read. Concurrent and later callers share the
  /// same future, so none resolves before the first read has settled.
  Future<void> initialize() => _initialRead ??= _readLocale();

  Future<void> _readLocale() async {
    if (_disposed) return;
    final generation = ++_readGeneration;
    final intent = _intentGeneration;
    _readInProgress = true;
    _notify();
    final result = await _safeRead();
    if (_disposed || generation != _readGeneration) return;
    _readInProgress = false;
    _firstReadComplete = true;
    if (result case CapabilitySuccess<PreferenceSnapshot?>(:final value)) {
      final decoded = _decodeSnapshot(value);
      if (decoded == null) {
        _protectRead(_failureCode ?? 'invalid_preferences');
        return;
      }
      final keepSessionChoice =
          _intentGeneration != intent || _intentGeneration > 0;
      _revision = value?.revision;
      _acknowledged = decoded;
      if (!keepSessionChoice) {
        _locale = decoded.locale;
      }
      // A session choice that matches the stored language needs no write.
      if (decoded.languageCode == _locale.languageCode) _pending = null;
      _bootstrapState = LocaleBootstrapState.ready;
      _writeBlocked = false;
      _failureCode = null;
      _notify();
      if (keepSessionChoice &&
          _acknowledged?.languageCode != _locale.languageCode) {
        await _enqueueSave(
          LocalePreferences(languageCode: _locale.languageCode),
        );
      }
      return;
    }
    _protectRead(_resultCode(result));
  }

  Future<CapabilityResult<PreferenceSnapshot?>> _safeRead() async {
    try {
      return await _store.read(LocalePreferences.namespace);
    } on Object {
      return const CapabilityFailure(
        PreferenceErrorCodes.unavailable,
        'Locale preference storage could not be read.',
      );
    }
  }

  LocalePreferences? _decodeSnapshot(PreferenceSnapshot? snapshot) {
    if (snapshot == null) {
      return LocalePreferences(languageCode: _fallbackLanguageCode);
    }
    if (snapshot.revision <= 0) {
      _failureCode = PreferenceErrorCodes.invalidRevision;
      return null;
    }
    try {
      return LocalePreferences.decode(snapshot.payload);
    } on LocalePreferencesFormatException catch (error) {
      _failureCode = error.code;
      return null;
    }
  }

  void _protectRead(String code) {
    _bootstrapState = LocaleBootstrapState.protectedReadFailure;
    _failureCode = code;
    _writeBlocked = true;
    _notify();
  }

  Future<void> setLocale(Locale next) async {
    if (_disposed) return;
    final code = LocalePreferences.isSupported(next.languageCode)
        ? next.languageCode
        : LocalePreferences.defaultLanguageCode;
    if (code == _locale.languageCode) return;
    _intentGeneration++;
    _locale = Locale(code);
    final desired = LocalePreferences(languageCode: code);
    _pending = desired;
    _notify();
    if (_bootstrapState == LocaleBootstrapState.ready && !_writeBlocked) {
      await _enqueueSave(desired);
    }
  }

  Future<void> _enqueueSave(LocalePreferences desired) {
    if (_disposed ||
        _bootstrapState != LocaleBootstrapState.ready ||
        _writeBlocked) {
      return Future<void>.value();
    }
    _pending = desired;
    if (_readInProgress) {
      _notify();
      return Future<void>.value();
    }
    _saveCount++;
    _failureCode = null;
    _notify();
    final operation = _saveTail.then((_) async {
      if (_disposed || _writeBlocked) return;
      await _write(desired);
    });
    _saveTail = operation.whenComplete(() {
      _saveCount--;
      _notify();
    });
    return _saveTail;
  }

  Future<void> _write(LocalePreferences desired) async {
    final payload = desired.encode();
    CapabilityResult<PreferenceSnapshot> result;
    try {
      result = await _store.replace(
        LocalePreferences.namespace,
        payload,
        expectedRevision: _revision,
      );
    } on Object {
      result = const CapabilityFailure(
        PreferenceErrorCodes.commitUnknown,
        'Locale preference commit acknowledgement is unavailable.',
      );
    }
    if (_disposed) return;
    if (result case CapabilitySuccess<PreferenceSnapshot>(:final value)) {
      if (value.payload != payload || value.revision <= (_revision ?? 0)) {
        _failureCode = PreferenceErrorCodes.commitUnknown;
        _writeBlocked = true;
        return;
      }
      _revision = value.revision;
      _acknowledged = desired;
      if (_pending == desired) _pending = null;
      _failureCode = null;
      return;
    }
    _failureCode = _resultCode(result);
    _writeBlocked = true;
  }

  static String _resultCode<T>(CapabilityResult<T> result) => switch (result) {
    CapabilityFailure<T>(:final code) => code,
    _ => PreferenceErrorCodes.unavailable,
  };

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _readGeneration++;
    super.dispose();
  }
}
