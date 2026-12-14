import 'dart:async';

import 'package:dakhl_restaurant/l10n/l10n.dart';
import 'package:dakhl_restaurant/settings/account_settings_controller.dart';
import 'package:dakhl_restaurant/settings/settings_surface.dart';
import 'package:dakhl_restaurant/shell/locale_preferences.dart';
import 'package:dakhl_restaurant/shell/locale_view_model.dart';
import 'package:dakhl_restaurant/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:madar_application/madar_application.dart';
import 'package:dakhl_restaurant/accounts/accounts_repository.dart';
import 'package:dakhl_restaurant/accounts/legacy_account_codec.dart';

import '../accounts/accounts_view_model_test.dart' show FixtureStore;
import '../support/preferences_store.dart';

void main() {
  group('LocaleViewModel', () {
    test('defaults to English without writing a preference', () async {
      final store = MemoryPreferencesStore();
      final model = LocaleViewModel(store: store);
      addTearDown(model.dispose);

      expect(model.locale, const Locale('en'));
      await model.initialize();

      expect(model.locale, const Locale('en'));
      expect(model.bootstrapState, LocaleBootstrapState.ready);
      expect(store.writes, isEmpty);
    });

    test('restores Arabic and persists only the selected language', () async {
      final store = MemoryPreferencesStore(
        snapshot: PreferenceSnapshot(
          payload: LocalePreferences(languageCode: 'ar').encode(),
          revision: 3,
        ),
      );
      final model = LocaleViewModel(store: store);
      addTearDown(model.dispose);

      await model.initialize();
      expect(model.locale, const Locale('ar'));
      expect(model.isRtl, isTrue);

      await model.setLocale(const Locale('en'));

      expect(model.locale, const Locale('en'));
      expect(store.snapshot!.revision, 4);
      expect(
        LocalePreferences.decode(store.snapshot!.payload).languageCode,
        'en',
      );
      expect(store.writes, hasLength(1));
    });

    test('protects a failed preference read and never overwrites it', () async {
      final store = MemoryPreferencesStore(readFailure: 'unavailable');
      final model = LocaleViewModel(store: store);
      addTearDown(model.dispose);
      await model.initialize();

      expect(model.bootstrapState, LocaleBootstrapState.protectedReadFailure);
      expect(model.failureCode, 'unavailable');
      await model.setLocale(const Locale('ar'));

      expect(model.locale, const Locale('ar'));
      expect(store.writes, isEmpty);
    });

    test('preserves incompatible preference bytes on read', () async {
      final store = MemoryPreferencesStore(
        snapshot: const PreferenceSnapshot(payload: '{broken', revision: 5),
      );
      final model = LocaleViewModel(store: store);
      addTearDown(model.dispose);

      await model.initialize();

      expect(model.bootstrapState, LocaleBootstrapState.protectedReadFailure);
      expect(model.failureCode, 'invalid_preferences');
      expect(store.snapshot!.payload, '{broken');
      expect(store.writes, isEmpty);
    });

    test('concurrent initialize calls wait for the same first read', () async {
      final store = _GatedPreferencesStore(
        PreferenceSnapshot(
          payload: LocalePreferences(languageCode: 'ar').encode(),
          revision: 2,
        ),
      );
      final model = LocaleViewModel(store: store);
      addTearDown(model.dispose);

      var firstDone = false, secondDone = false;
      final first = model.initialize().then((_) => firstDone = true);
      final second = model.initialize().then((_) => secondDone = true);
      await pumpEventQueue();

      expect(store.reads, 1);
      expect(firstDone, isFalse);
      expect(secondDone, isFalse, reason: 'must not resolve before the read');

      store.gate.complete();
      await Future.wait([first, second]);
      expect(model.locale, const Locale('ar'));
      expect(model.bootstrapState, LocaleBootstrapState.ready);
      await model.initialize();
      expect(store.reads, 1);
    });

    test(
      'returning to the saved language before the read leaves nothing unsaved',
      () async {
        final store = _GatedPreferencesStore(
          PreferenceSnapshot(
            payload: LocalePreferences(languageCode: 'ar').encode(),
            revision: 2,
          ),
        );
        final model = LocaleViewModel(
          store: store,
          initialLocale: const Locale('ar'),
        );
        addTearDown(model.dispose);

        final read = model.initialize();
        await model.setLocale(const Locale('en'));
        await model.setLocale(const Locale('ar'));
        expect(model.hasUnsavedLocale, isTrue);

        store.gate.complete();
        await read;

        expect(model.locale, const Locale('ar'));
        expect(model.hasUnsavedLocale, isFalse);
        expect(store.writes, isEmpty);
      },
    );
  });

  testWidgets('settings exposes localized language control and applies it', (
    tester,
  ) async {
    final preferences = MemoryPreferencesStore();
    final locale = LocaleViewModel(store: preferences);
    addTearDown(locale.dispose);
    await locale.initialize();

    final accountStore = FixtureStore();
    final repository = AccountsRepository(store: accountStore);
    await repository.open();
    await repository.save(const LegacyAccountCodec().empty());
    final settings = AccountSettingsController(repository);

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: locale,
        builder: (context, _) => MaterialApp(
          locale: locale.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: DakhlTheme.forLocale(locale.locale),
          home: Scaffold(
            body: SettingsSurface(
              controller: settings,
              dataSurface: const SizedBox.shrink(),
              localeViewModel: locale,
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Language & Direction'));
    await tester.pumpAndSettle();
    expect(find.text('App Language'), findsOneWidget);
    expect(find.text('Display language'), findsOneWidget);

    await tester.tap(find.byKey(const Key('settings-language-selector')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية · Arabic (Right-to-Left)').last);
    await tester.pumpAndSettle();

    expect(locale.locale, const Locale('ar'));
    expect(find.text('لغة التطبيق'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('removing the locale model while its section is open is safe', (
    tester,
  ) async {
    final locale = LocaleViewModel(store: MemoryPreferencesStore());
    addTearDown(locale.dispose);
    await locale.initialize();
    final repository = AccountsRepository(store: FixtureStore());
    await repository.open();
    await repository.save(const LegacyAccountCodec().empty());
    final settings = AccountSettingsController(repository);

    Widget app(LocaleViewModel? model) => MaterialApp(
      locale: const Locale('en'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Scaffold(
        body: SettingsSurface(
          controller: settings,
          dataSurface: const SizedBox.shrink(),
          localeViewModel: model,
        ),
      ),
    );

    await tester.pumpWidget(app(locale));
    await tester.tap(find.text('Language & Direction'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('settings-language-selector')), findsOneWidget);

    await tester.pumpWidget(app(null));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('settings-language-selector')), findsNothing);
    expect(find.text('Language & Direction'), findsNothing);
  });
}

/// Holds the first read open until [gate] completes.
final class _GatedPreferencesStore implements LocalPreferencesStore {
  _GatedPreferencesStore(this.snapshot);
  PreferenceSnapshot? snapshot;
  final gate = Completer<void>();
  final List<String> writes = [];
  var reads = 0;
  @override
  Future<CapabilityResult<PreferenceSnapshot?>> read(String namespace) async {
    reads++;
    await gate.future;
    return CapabilitySuccess(snapshot);
  }

  @override
  Future<CapabilityResult<PreferenceSnapshot>> replace(
    String namespace,
    String payload, {
    int? expectedRevision,
  }) async {
    writes.add(payload);
    snapshot = PreferenceSnapshot(
      payload: payload,
      revision: (snapshot?.revision ?? 0) + 1,
    );
    return CapabilitySuccess(snapshot!);
  }
}
