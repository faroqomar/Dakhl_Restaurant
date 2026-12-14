import 'package:flutter/widgets.dart';

import '../accounts/core_categories.dart';

import 'app_localizations.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

export 'app_localizations.dart';
export 'app_localizations_ar.dart';
export 'app_localizations_en.dart';

/// Resolves active [AppLocalizations] from [context], falling back gracefully
/// when an isolated widget or test renders without [AppLocalizations.delegate].
AppLocalizations l10nOf(BuildContext context) {
  final found = AppLocalizations.of(context);
  if (found != null) return found;
  final locale = Localizations.maybeLocaleOf(context);
  if (locale?.languageCode == 'ar') return AppLocalizationsAr();
  if (locale == null && Directionality.maybeOf(context) == TextDirection.rtl) {
    return AppLocalizationsAr();
  }
  return AppLocalizationsEn();
}

final _arabicScript = RegExp(
  r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]',
);

/// Whether [text] contains Arabic-script characters. PDF text must render
/// such runs right-to-left, because the pdf package shapes Arabic only there.
bool containsArabicScript(String text) => _arabicScript.hasMatch(text);

/// Resolves [AppLocalizations] outside a widget tree (e.g., report builders).
AppLocalizations l10nForCode(String? languageCode) =>
    languageCode == 'ar' ? AppLocalizationsAr() : AppLocalizationsEn();

extension DakhlL10nHelpers on AppLocalizations {
  bool get isRtl => localeName == 'ar';

  String displayCategoryName(String? id, String? storedName) {
    switch (id) {
      case 'samoon':
        if (storedName == null || storedName == coreCategoryNames['samoon']) {
          return builtinCategorySamoon;
        }
      case 'bread':
        if (storedName == null || storedName == coreCategoryNames['bread']) {
          return builtinCategoryBread;
        }
      case 'falafel':
        if (storedName == null || storedName == coreCategoryNames['falafel']) {
          return builtinCategoryFalafel;
        }
      case 'market':
        if (storedName == null || storedName == coreCategoryNames['market']) {
          return builtinCategoryMarket;
        }
    }
    if (storedName != null && storedName.isNotEmpty) return storedName;
    return builtinCategoryFallback;
  }

  String displayOrderType(String stored) => switch (stored) {
    'صالة' => orderTypeDineIn,
    'سفري' => orderTypeTakeaway,
    'توصيل' => orderTypeDelivery,
    _ => stored,
  };
}
