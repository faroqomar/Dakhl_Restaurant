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
}
