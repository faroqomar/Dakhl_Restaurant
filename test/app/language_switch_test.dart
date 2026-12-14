import 'dart:convert';

import 'package:dakhl_restaurant/accounts/accounts_repository.dart';
import 'package:dakhl_restaurant/accounts/accounts_view_model.dart';
import 'package:dakhl_restaurant/accounts/legacy_account_codec.dart';
import 'package:dakhl_restaurant/app/app.dart';
import 'package:dakhl_restaurant/shell/locale_preferences.dart';
import 'package:dakhl_restaurant/shell/shell_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:madar_application/madar_application.dart';

import '../accounts/accounts_view_model_test.dart' show FixtureStore;

Future<AccountsViewModel> _savedAccount() async {
  const codec = LegacyAccountCodec();
  final engine = FixtureStore()
    ..document = DocumentSnapshot(
      payload: utf8.decode(codec.encode(codec.empty())),
      revision: 1,
      fence: const StorageFence(
        storeId: 'fixture-store',
        generation: 'fixture-generation',
      ),
      writeToken: 'fixture',
    );
  final account = AccountsViewModel(
    repository: AccountsRepository(store: engine),
  );
  await account.initialize();
  return account;
}

/// Namespace-isolated test double, so the shell and language preferences
/// persist independently exactly as the native store keeps them.
final class _NamespacedPreferencesStore implements LocalPreferencesStore {
  final Map<String, PreferenceSnapshot> snapshots = {};
  final List<(String, String)> writes = [];

  @override
  Future<CapabilityResult<PreferenceSnapshot?>> read(String namespace) async =>
      CapabilitySuccess(snapshots[namespace]);

  @override
  Future<CapabilityResult<PreferenceSnapshot>> replace(
    String namespace,
    String payload, {
    int? expectedRevision,
  }) async {
    final current = snapshots[namespace];
    if (expectedRevision != current?.revision) {
      return const CapabilityFailure(
        PreferenceErrorCodes.conflict,
        'Fixture conflict',
      );
    }
    writes.add((namespace, payload));
    final next = PreferenceSnapshot(
      payload: payload,
      revision: (current?.revision ?? 0) + 1,
    );
    snapshots[namespace] = next;
    return CapabilitySuccess(next);
  }
}

void main() {
  void desktop(WidgetTester tester) {
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<ShellViewModel> pumpApp(
    WidgetTester tester,
    _NamespacedPreferencesStore store,
    AccountsViewModel account,
  ) async {
    ShellViewModel? shell;
    await tester.pumpWidget(
      DakhlRestaurantApp(
        key: UniqueKey(),
        accounts: account,
        preferencesStore: store,
        onShellReady: (value) => shell = value,
      ),
    );
    await tester.pumpAndSettle();
    return shell!;
  }

  TextDirection shellDirection(WidgetTester tester) =>
      Directionality.of(tester.element(find.byType(Scaffold).first));

  testWidgets('full app defaults to English, switches to Arabic and back, '
      'and restores the saved language after restart', (tester) async {
    desktop(tester);
    final account = await _savedAccount();
    addTearDown(account.dispose);
    final store = _NamespacedPreferencesStore();

    final shell = await pumpApp(tester, store, account);
    expect(shellDirection(tester), TextDirection.ltr);
    expect(store.snapshots[LocalePreferences.namespace], isNull);

    await shell.navigate('settings');
    await tester.pumpAndSettle();
    expect(find.text('Settings & Backups'), findsWidgets);
    await tester.tap(find.text('Language & Direction'));
    await tester.pumpAndSettle();
    expect(find.text('App Language'), findsOneWidget);

    await tester.tap(find.byKey(const Key('settings-language-selector')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية · Arabic (Right-to-Left)').last);
    await tester.pumpAndSettle();

    expect(shellDirection(tester), TextDirection.rtl);
    expect(find.text('لغة التطبيق'), findsOneWidget);
    expect(find.text('App Language'), findsNothing);
    expect(
      LocalePreferences.decode(
        store.snapshots[LocalePreferences.namespace]!.payload,
      ).languageCode,
      'ar',
    );

    // Restart: the saved Arabic choice is restored before the app is shown.
    await tester.pumpWidget(const SizedBox.shrink());
    final restarted = await pumpApp(tester, store, account);
    expect(shellDirection(tester), TextDirection.rtl);
    expect(restarted.routeId, 'settings');
    expect(find.text('الإعدادات والنسخ'), findsWidgets);

    await tester.tap(find.text('اللغة والاتجاه'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('settings-language-selector')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English · الإنجليزية (من اليسار لليمين)').last);
    await tester.pumpAndSettle();

    expect(shellDirection(tester), TextDirection.ltr);
    expect(find.text('App Language'), findsOneWidget);
    expect(
      LocalePreferences.decode(
        store.snapshots[LocalePreferences.namespace]!.payload,
      ).languageCode,
      'en',
    );
    final localeWrites = store.writes
        .where((write) => write.$1 == LocalePreferences.namespace)
        .map((write) => LocalePreferences.decode(write.$2).languageCode);
    expect(localeWrites, ['ar', 'en']);
    expect(tester.takeException(), isNull);
  });
}
