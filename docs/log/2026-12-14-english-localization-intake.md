# English and Arabic localization

Date: 2026-12-14. Status: **committed in [PR #17](https://github.com/faroqomar/Dakhl_Restaurant/pull/17); owner tried the macOS build and approved; automated review findings addressed; merge pending checks.**

## Request

The owner asked for the whole app in good English, with English typography and design, plus a setting to switch between Arabic and English. When the local Penpot instance proved unavailable, the owner said Penpot is no longer needed, waived the design step for this feature, and asked to remove all Penpot project files including historical designs and evidence ([decision 0023](../decisions/0023-retire-penpot.md)).

## Ownership

App work only: localization resources, settings UI, direction, typography and report composition belong to Dakhl_Restaurant. The language preference is stored through Madar's existing opaque `LocalPreferencesStore` port in its own namespace. Madar runtime/API/package changes: **N/A** (no shared contract changed).

## Change

- **Resources:** `l10n.yaml`, `lib/l10n/app_en.arb` / `app_ar.arb` (generated `AppLocalizations`), helpers in `lib/l10n/l10n.dart` (`l10nOf`, `l10nForCode`, `displayCategoryName`, `displayOrderType`). English plural forms were added where older keys produced "1 items".
- **Setting:** Settings → "Language & Direction" / "اللغة والاتجاه" with a selector (`settings-language-selector`): English (left-to-right) or Arabic (right-to-left). `LocaleViewModel` persists only the chosen code. With nothing saved the app starts in English. A failed or incompatible preference read is never overwritten; the choice then applies to the session only and the tab says so.
- **App root:** `DakhlRestaurantApp` and `PortableRestaurantHost` take locale, delegates, direction and theme (`DakhlTheme.forLocale`) from the view model and rebuild on change. The first frame waits at most 400 ms for the saved language to avoid flashing the wrong one. Optional `initialLocale` sets the default when nothing is saved; it is never written.
- **Typography:** English uses the bundled Inter font with its own text scale (with Amiri as fallback for Arabic record values). Arabic keeps Amiri, unchanged. The existing Arabic golden baselines still match.
- **Surfaces localized:** shell/navigation, sales, held orders, returns, sales history, inventory/catalog, stock history and movements, daily cash, categories and editors, suppliers/debts/payments, accounts and portable backups, reports, PDF viewer and settings. Layout uses directional alignment so English mirrors correctly.
- **Reports/PDFs** follow the current language: English PDFs are left-to-right with Inter; Arabic PDF layout and typography are unchanged. Receipt/report caches include the language so a switch regenerates them. Already-saved reports are fixed bytes and are not rewritten. One visible change in Arabic PDFs: some filter values that used to print raw codes (`cash`, `completed`) now print readable labels, and an empty filter prints "الكل".
- **Not translated (stored data):** built-in category names, order types, the "قطعة" unit default for stored invoice lines, the held-order "طلب N" label (shown as "Order N" in English), journal undo reasons, the `'تالف: '` loss-note prefix, and user-entered names/notes. These are displayed through mapping helpers where a built-in value exists. Units, the opening-stock note and the held-order swap label are stored in canonical Arabic in both languages and translated only on screen.
- **Dev-only harnesses** (`lib/platform/*`, `integration_test/*`) stay Arabic; they pass `initialLocale: const Locale('ar')` so their existing Arabic assertions hold.

## Verification

- `flutter analyze`: no issues.
- Full `flutter test` before review: **1,461 passed, 0 failed**. After the review rounds: **1,472 passed, 0 failed**, `flutter analyze` and `dart format --set-exit-if-changed` clean. An earlier run had 6 failures in `test/accounts/real_store_bootstrap_surface_test.dart`: the new first-frame language gate read a real SQLite preference store inside fake-async test time and stalled. The C0 harness now initializes the language model on the real event loop before mounting, as it already does for account I/O.
- New tests: language view model (default English with no write, Arabic restore, protected read, corrupt bytes); settings language control; full-app English→Arabic→restart→English switch with exact persisted writes `['ar', 'en']`; English rendering tests for shell/sales, inventory, sales history, daily cash, categories, suppliers, accounts, portable backups, settings and report PDFs.
- Not done: no manual run on a macOS/iOS/Android device in English; no native integration test run; no independent reviewer pass; no benchmark (no performance-sensitive change beyond the bounded 400 ms first-frame wait).

## Handoff

Work was done by seven parallel Claude workers with separate file ownership plus the lead, then two review-fix workers. New keys went through a locked merge script. Owner approval: the owner opened the macOS debug build in this session and replied "it good commit it and push it and merge it" (2026-12-14). Remaining: merge after hosted CI passes; native iOS/Android integration runs in English were not performed.

## Review round (PR #17, cubic)

The automated reviewer reported 45 findings. Fixed: remaining Arabic error/label fallbacks (localization argument now required), supplier-payment notes in English reports, canonical storage of unit/opening note/swap label, a settings crash when the language model is removed, two `LocaleViewModel` startup races, English probe-PDF direction, a native test that could inherit a saved English preference, one shared constant for built-in category names, duplicate label maps, and doc recovery pointers (now `git show 314769c:<path>` with relative links). Not changed: Arabic plural agreement and the mixed Iraqi/standard Arabic register; both are existing Arabic copy outside this PR's scope.
