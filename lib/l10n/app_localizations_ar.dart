// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'دفتر · حسابات المطعم';

  @override
  String get brandName => 'دفتر';

  @override
  String get brandSubtitle => 'حسابات المطعم';

  @override
  String get currencyCode => 'د.ع';

  @override
  String get currencyFullName => 'الدينار العراقي · د.ع';

  @override
  String get navSales => 'المبيعات';

  @override
  String get navSaleHistory => 'سجل المبيعات';

  @override
  String get navInventory => 'المخزن';

  @override
  String get navExpenses => 'المصاريف اليومية';

  @override
  String get navStatement => 'كشف الحساب';

  @override
  String get navSuppliers => 'الموردون';

  @override
  String get navInvoices => 'فواتير المشتريات';

  @override
  String get navMaterials => 'المواد والأسعار';

  @override
  String get navPayments => 'التسديدات';

  @override
  String get navCash => 'القاصة';

  @override
  String get navCategories => 'الخانات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get navSettingsDrawer => 'الإعدادات والنسخ';

  @override
  String get navGroupSalesInventory => 'البيع والمخزن';

  @override
  String get navGroupPurchasing => 'المشتريات والموردون';

  @override
  String get navGroupAccounts => 'الحسابات';

  @override
  String get navGroupManagement => 'الإدارة';

  @override
  String get shellMainMenuTooltip => 'القائمة الرئيسية';

  @override
  String get shellCloseMenu => 'إغلاق القائمة';

  @override
  String get shellQuickAccess => 'وصول سريع';

  @override
  String get shellCustomizeShortcuts => 'تخصيص الاختصارات';

  @override
  String get shellUndo => 'تراجع';

  @override
  String get shellRetry => 'إعادة المحاولة';

  @override
  String get shellLoadingPrefs => 'جارٍ تحميل إعدادات العرض…';

  @override
  String get shellReadFailed =>
      'تعذّرت قراءة الإعدادات؛ التنقل لهذه الجلسة فقط.';

  @override
  String get shellSavingPrefs => 'جارٍ حفظ إعدادات العرض…';

  @override
  String get shellConflictPrefs =>
      'تغيّرت الإعدادات المحفوظة؛ أعد قراءتها قبل الحفظ.';

  @override
  String get shellCommitUnknown => 'تعذّر تأكيد الحفظ؛ أعد التحقق.';

  @override
  String get shellSaveFailed => 'تعذّر الحفظ. بقيت تغييراتك؛ أعد المحاولة.';

  @override
  String get shellSessionOnly =>
      'تغييرات العرض لهذه الجلسة فقط؛ لم تُحفظ على جهازك.';

  @override
  String get shellSavedOnDevice => 'محفوظ على جهازك';

  @override
  String get shellPendingOperation =>
      'هناك عملية غير مؤكدة؛ أعد التحقق من العملية نفسها.';

  @override
  String get shellSavingOperation => 'جارٍ حفظ العملية…';

  @override
  String get shellDemoOnlyToast => 'عرض تجريبي فقط';

  @override
  String get shortcutsDialogTitle => 'اختصارات الشريط العلوي';

  @override
  String shortcutSlotLabel(int number) {
    return 'الاختصار $number';
  }

  @override
  String get shortcutNone => 'بدون اختصار';

  @override
  String get shortcutsSaveButton => 'حفظ الاختصارات';

  @override
  String get shortcutsRereadSettings => 'إعادة قراءة الإعدادات';

  @override
  String get shortcutsConflictError =>
      'تغيّرت الإعدادات المحفوظة؛ أعد قراءتها ثم راجع اختياراتك قبل الحفظ.';

  @override
  String get shortcutsSaveError =>
      'تعذّر حفظ الاختصارات. بقيت اختياراتك؛ أعد المحاولة.';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionSave => 'حفظ';

  @override
  String get actionSaveChanges => 'حفظ التغييرات';

  @override
  String get actionClose => 'إغلاق';

  @override
  String get actionRetry => 'إعادة المحاولة';

  @override
  String get actionReverify => 'إعادة التحقق';

  @override
  String get actionDelete => 'حذف';

  @override
  String get actionConfirmDelete => 'تأكيد الحذف';

  @override
  String get actionEdit => 'تعديل';

  @override
  String get actionAdd => 'إضافة';

  @override
  String get actionEnable => 'تفعيل';

  @override
  String get actionDisable => 'تعطيل';

  @override
  String get actionPrevious => 'السابق';

  @override
  String get actionNext => 'التالي';

  @override
  String get actionApplyFilter => 'تطبيق التصفية';

  @override
  String get actionClearAll => 'مسح / الكل';

  @override
  String get actionResetFilters => 'إعادة ضبط التصفية';

  @override
  String get actionPickDate => 'اختيار التاريخ';

  @override
  String get actionOpenPdf => 'فتح PDF';

  @override
  String get actionSavePdf => 'حفظ PDF';

  @override
  String get actionSharePdf => 'مشاركة PDF';

  @override
  String get actionPrintPdf => 'طباعة PDF';

  @override
  String get actionExportPdf => 'تصدير PDF';

  @override
  String get actionExportViewPdf => 'تصدير هذا العرض PDF';

  @override
  String get commonAll => 'الكل';

  @override
  String get commonUnnamed => 'بدون اسم';

  @override
  String get commonNotRecorded => 'غير مسجّل';

  @override
  String get commonNote => 'ملاحظة';

  @override
  String get commonNotesOptional => 'ملاحظات اختيارية';

  @override
  String get commonDate => 'التاريخ';

  @override
  String get commonFromDate => 'من تاريخ';

  @override
  String get commonToDate => 'إلى تاريخ';

  @override
  String get commonDateYmdHint => 'YYYY-MM-DD';

  @override
  String get commonAmount => 'المبلغ';

  @override
  String get commonAmountIqd => 'المبلغ · د.ع';

  @override
  String get commonReason => 'السبب';

  @override
  String get commonCorrectionReason => 'سبب التصحيح';

  @override
  String get commonPiece => 'قطعة';

  @override
  String commonWorkingPrefix(String label) {
    return 'جارٍ $label';
  }

  @override
  String get commonSavingIndicator => 'جارٍ الحفظ';

  @override
  String get commonLoading => 'جارٍ التحميل...';

  @override
  String get commonEmptyTitle => 'لا توجد بيانات للعرض';

  @override
  String get commonEmptyMessage => 'ستظهر البيانات هنا عند توفرها.';

  @override
  String get commonCloseDialog => 'إغلاق النافذة';

  @override
  String get commonDiscardTitle => 'تغييرات غير محفوظة';

  @override
  String get commonDiscardPrompt => 'هل تريد تجاهل التغييرات؟';

  @override
  String get commonDiscardSubtext => 'إلغاء المغادرة يحتفظ بالمحتوى الحالي.';

  @override
  String get commonKeepEditing => 'متابعة التعديل';

  @override
  String get commonDiscardChanges => 'تجاهل التغييرات';

  @override
  String get commonPaginationLabel => 'صفحات النتائج';

  @override
  String commonPageOf(int page, int count) {
    return 'صفحة $page من $count';
  }

  @override
  String get commonPreviousPage => 'الصفحة السابقة';

  @override
  String get commonNextPage => 'الصفحة التالية';

  @override
  String commonDecrease(String label) {
    return 'تقليل $label';
  }

  @override
  String commonIncrease(String label) {
    return 'زيادة $label';
  }

  @override
  String get languageSectionTitle => 'لغة التطبيق';

  @override
  String get languageSectionSubtitle =>
      'التبديل بين العربية والإنجليزية لواجهة التطبيق والخط والاتجاه والتقارير. يُطبّق التغيير فوراً ويُحفظ على هذا الجهاز.';

  @override
  String get languageFieldLabel => 'لغة العرض';

  @override
  String get languageEnglishOption => 'English · الإنجليزية (من اليسار لليمين)';

  @override
  String get languageArabicOption => 'العربية (من اليمين لليسار)';

  @override
  String get languageCurrentSummaryEn => 'الإنجليزية · من اليسار لليمين';

  @override
  String get languageCurrentSummaryAr => 'العربية · من اليمين لليسار';

  @override
  String get languageReadoutLabel => 'اللغة والاتجاه';

  @override
  String get settingsPageTitle => 'الإعدادات والنسخ';

  @override
  String get settingsPageSubtitle => 'رتّب دفتر بالطريقة اللي تناسب شغلك.';

  @override
  String get settingsTabRestaurant => 'المطعم والوصل';

  @override
  String get settingsTabWorkflow => 'البيع والاختصارات';

  @override
  String get settingsTabBackups => 'النسخ والبيانات';

  @override
  String get settingsTabAbout => 'عن دفتر';

  @override
  String get settingsUnsavedStatus => 'عندك تعديلات غير محفوظة';

  @override
  String get settingsSavedStatus => 'إعداداتك محفوظة';

  @override
  String get settingsDiscardEdits => 'إلغاء التعديلات';

  @override
  String get settingsSavedSuccess => 'تم حفظ الإعدادات.';

  @override
  String get settingsSaveUnknown =>
      'تعذّر تأكيد الحفظ. أعد التحقق قبل المحاولة.';

  @override
  String get settingsSaveFailed =>
      'تعذّر حفظ الإعدادات. راجع القيم أو أعد فتح الإعدادات إذا تغيّرت الحسابات.';

  @override
  String get settingsAddPendingTypeFirst =>
      'أضف نوع الطلب المكتوب أو امسحه قبل الحفظ.';

  @override
  String get settingsInvalidOrderType =>
      'أضف نوعاً فريداً، مع نوع متاح واحد على الأقل وبحد أقصى 20 نوعاً.';

  @override
  String get settingsReceiptHeading => 'اسم مطعمك على كل وصل';

  @override
  String get settingsReceiptSubheading =>
      'عدّل معلومات الوصل، وشوف شكلها قبل الحفظ.';

  @override
  String get settingsReceiptFormTitle => 'هوية وصل المطعم';

  @override
  String get settingsRestaurantNameLabel => 'اسم المطعم في الوصل';

  @override
  String get settingsContactLabel => 'رقم أو عنوان للتواصل · اختياري';

  @override
  String get settingsFooterLabel => 'عبارة أسفل الوصل · اختياري';

  @override
  String get settingsLivePreviewTitle => 'معاينة مباشرة · دفتر / وصل بيع نقدي';

  @override
  String get settingsYourRestaurantPlaceholder => 'اسم مطعمك';

  @override
  String get settingsPreviewColumns =>
      'الصنف                         الكمية · المبلغ';

  @override
  String get settingsPreviewSampleBody => 'تفاصيل طلبك تظهر هنا عند البيع';

  @override
  String get settingsPreviewNote => 'تحفظ التغييرات للوصولات القادمة.';

  @override
  String get settingsWorkflowHeading => 'وصول أسرع، وبيع أوضح';

  @override
  String get settingsWorkflowSubheading =>
      'اختار صفحاتك المفضلة وأنواع طلباتك.';

  @override
  String get settingsTopBarShortcutsTitle => 'اختصارات الشريط العلوي';

  @override
  String get settingsTopBarShortcutsHint =>
      'ترتيبها هنا هو ترتيبها من اليمين لليسار.';

  @override
  String get settingsMoveShortcutEarlier => 'نقل لليمين';

  @override
  String get settingsOrderTypesTitle => 'أنواع الطلبات';

  @override
  String get settingsOrderTypesHint =>
      'أضف أنواع شغلك، وحدد النوع الافتراضي للبيع. لا تتغير أسماء الطلبات المحفوظة.';

  @override
  String get settingsDefaultOrderTypeLabel => 'النوع الافتراضي';

  @override
  String get settingsRenameOrderTypeTitle => 'تعديل نوع الطلب';

  @override
  String get settingsOrderTypeNameLabel => 'اسم نوع الطلب';

  @override
  String get settingsNewOrderTypeLabel => 'نوع طلب جديد';

  @override
  String get settingsMoveUp => 'نقل لأعلى';

  @override
  String get settingsMoveDown => 'نقل لأسفل';

  @override
  String get settingsManageListsTitle => 'تعديل قوائم التطبيق';

  @override
  String get settingsListCategories => 'خانات المصاريف';

  @override
  String get settingsListMaterials => 'المواد والأسعار';

  @override
  String get settingsListInventory => 'أصناف البيع';

  @override
  String get settingsAboutHeading => 'دفتر، لحسابات مطعمك';

  @override
  String get settingsAboutSubtitle => 'مساحة محلية خاصة لإدارة شغلك اليومي.';

  @override
  String get settingsAboutAppVersion => 'إصدار التطبيق';

  @override
  String get settingsAboutStorageLabel => 'الحفظ';

  @override
  String get settingsAboutStorageValue => 'محلي على هذا الجهاز';

  @override
  String get settingsAccountingNotesTitle => 'ملاحظات الحساب';

  @override
  String get settingsAccountingNote1 =>
      'اليومي والقاصة منفصلان. حصة القاصة تخصم مرة واحدة.';

  @override
  String get settingsAccountingNote2 =>
      'الرصيد مو صافي الربح. هذا سجل مبالغ نقدية، وليس تقرير أرباح.';

  @override
  String get settingsAccountingNote3 =>
      'قائمة المورد تسجل الدين؛ التسديد يدخل بالمصاريف ويخصم من مصدر الدفع.';

  @override
  String get settingsUndoLastChangeLabel => 'التراجع عن آخر تغيير';

  @override
  String get settingsUndoLastChangeButton => 'تراجع عن آخر تغيير';

  @override
  String get orderTypeDineIn => 'صالة';

  @override
  String get orderTypeTakeaway => 'سفري';

  @override
  String get orderTypeDelivery => 'توصيل';

  @override
  String get builtinCategorySamoon => 'الصمون';

  @override
  String get builtinCategoryBread => 'الخبز';

  @override
  String get builtinCategoryFalafel => 'الفلافل';

  @override
  String get builtinCategoryMarket => 'الأسواق';

  @override
  String get builtinCategoryFallback => 'خانة';

  @override
  String get statusAccountsLoading => 'جارٍ تحميل الحسابات…';

  @override
  String get statusAccountsAbsent => 'لا توجد حسابات محفوظة بعد';

  @override
  String get statusAccountsSaving => 'جارٍ الحفظ…';

  @override
  String get statusAccountsSaved => 'محفوظ على جهازك';

  @override
  String get statusAccountsProtected => 'تعذّر فتح الحسابات';

  @override
  String get statusAccountsCommitUnknown => 'تعذّر تأكيد الحفظ؛ أعد التحقق.';

  @override
  String get statusAccountsConflict =>
      'تغيّرت الحسابات المحفوظة؛ أعد قراءتها قبل المتابعة.';

  @override
  String get statusAccountsImportReady => 'النسخة المحددة جاهزة للاستبدال';

  @override
  String get statusAccountsRecoveryReady =>
      'النسخة المحلية السابقة جاهزة للاستعادة';

  @override
  String get statusAccountsUnsupportedVersion => 'إصدار الملف غير مدعوم';

  @override
  String get statusAccountsInvalidPayload => 'الملف غير صالح للاستيراد';

  @override
  String get statusAccountsTooLarge => 'حجم الملف أكبر من المسموح';

  @override
  String get statusAccountsNoPrevious => 'لا توجد نسخة محلية سابقة';

  @override
  String get statusAccountsFileError => 'تعذّر فتح الملف';

  @override
  String get statusAccountsSaveFailed => 'تعذّر الحفظ';

  @override
  String get accountsPageTitle => 'الإعدادات والنسخ';

  @override
  String get accountsSectionTitle => 'البيانات والنسخ';

  @override
  String get accountsFailedHint => 'تغييراتك ما زالت معروضة. أعد المحاولة.';

  @override
  String get accountsProtectedHint =>
      'الحسابات الحالية محفوظة دون تغيير. يمكنك إعادة المحاولة أو فحص النسخة المحلية السابقة.';

  @override
  String get accountsSaveButton => 'حفظ الحسابات';

  @override
  String get accountsImportButton => 'استيراد الحسابات';

  @override
  String get accountsExportButton => 'تصدير الحسابات';

  @override
  String get accountsRestorePreviousButton => 'استعادة النسخة السابقة';

  @override
  String get accountsReplaceTitle => 'استبدال الحسابات الحالية؟';

  @override
  String get accountsRestoreTitle => 'استعادة النسخة المحلية السابقة؟';

  @override
  String get accountsReplaceBody =>
      'ستُستبدل الحسابات بالنسخة المحددة. تبقى ملفات الحسابات الحالية محفوظة.';

  @override
  String get accountsRestoreBody =>
      'ستُستبدل الحسابات بالنسخة المحلية السابقة. تبقى ملفات الحسابات الحالية محفوظة.';

  @override
  String get accountsReplaceConfirm => 'استبدال الحسابات';

  @override
  String get accountsChooseAnotherFile => 'اختيار ملف آخر';

  @override
  String get accountsCheckFilePrompt =>
      'تحقّق من الملف واختر نسخة أخرى. لم تتغيّر الحسابات الحالية.';

  @override
  String get accountsOpenFirstPrompt => 'افتح حساباً من الإعدادات أولاً.';

  @override
  String get accountsPortableUnavailable =>
      'خدمة ملفات الحساب الكامل غير متاحة.';

  @override
  String get portableErrUnsupportedVersion =>
      'إصدار الملف غير مدعوم (يتطلب الإصدار 12)';

  @override
  String get portableErrInvalidPayload => 'الملف غير صالح للاستيراد';

  @override
  String get portableErrTooLarge =>
      'حجم الملف أكبر من المسموح (الحد الأقصى 20 ميغابايت)';

  @override
  String get portableErrConflict =>
      'تغيّرت الحسابات المحفوظة؛ أعد قراءتها قبل المتابعة.';

  @override
  String get portableErrCommitUnknown => 'تعذّر تأكيد الحفظ؛ أعد التحقق.';

  @override
  String get portableErrNoPrevious => 'لا توجد نسخة سابقة متاحة للاستعادة.';

  @override
  String get portableErrNoPending => 'لا توجد نسخة جاهزة للاستيراد.';

  @override
  String get portableErrFileUnreadable => 'تعذّر فتح أو قراءة الملف.';

  @override
  String get portableErrCancelled => 'تم إلغاء اختيار الملف.';

  @override
  String get portableErrBusy => 'العملية قيد التنفيذ حالياً.';

  @override
  String get portableErrDisposed => 'تم إنهاء واجهة النقل.';

  @override
  String get portableErrCorrupt => 'محتوى الملف غير صالح أو تالف.';

  @override
  String get portableErrUnsavedImport =>
      'توجد نسخة مستوردة قيد الانتظار؛ ألغها أولاً.';

  @override
  String get portableErrMissing =>
      'لم يتم العثور على وثيقة الحسابات في وحدة التخزين.';

  @override
  String portableErrGeneric(String code) {
    return 'تعذّر إكمال العملية ($code).';
  }

  @override
  String get portableBackupExportSuccess => 'تم تصدير النسخة الاحتياطية بنجاح.';

  @override
  String portableBackupExportFailed(String detail) {
    return 'تعذّر تصدير الحسابات: $detail';
  }

  @override
  String portableBackupImportFailed(String detail) {
    return 'تعذّر استيراد الملف: $detail';
  }

  @override
  String get portableImportReady =>
      'النسخة المحددة جاهزة للمعاينة وتأكيد الاستبدال.';

  @override
  String get portablePreviousReady =>
      'النسخة السابقة جاهزة للمعاينة. أكد الاستعادة بعد مراجعة المحتوى.';

  @override
  String get portableImportCancelled =>
      'تم إلغاء الاستيراد؛ تم الإبقاء على الحسابات الحالية.';

  @override
  String portableConfirmImportBody(String name) {
    return 'ستُستبدل الحسابات بالنسخة المحددة ($name). تُحفظ نسخة من البيانات الحالية تلقائياً في سجل النسخ قبل الاستبدال.';
  }

  @override
  String get portableImportSuccess =>
      'تم استبدال الحسابات بنجاح وحفظ النسخة السابقة.';

  @override
  String portableImportFailed(String detail) {
    return 'تعذّر استبدال الحسابات: $detail';
  }

  @override
  String get portableReconcileSuccess =>
      'تم التحقق من الحفظ بنجاح واعتماد النسخة المستوردة.';

  @override
  String portableReconcileFailed(String detail) {
    return 'تعذّر إعادة التحقق: $detail';
  }

  @override
  String get portableReloadSuccess =>
      'تم تحديث حالة الحسابات بنجاح من وحدة التخزين.';

  @override
  String portableReloadFailed(String detail) {
    return 'تعذّر تحديث الحالة: $detail';
  }

  @override
  String get portableBusySaving => 'جارٍ تنفيذ العملية وحفظ البيانات…';

  @override
  String get portableUnknownBanner =>
      'تعذّر تأكيد الحفظ؛ أعد التحقق للتأكد من حالة النسخة.';

  @override
  String get portableReloadBanner =>
      'تغيّرت الحسابات المحفوظة في وحدة التخزين؛ أعد قراءتها قبل المتابعة.';

  @override
  String get portablePreviousSummaryTitle => 'ملخص النسخة السابقة';

  @override
  String get portableImportSummaryTitle => 'ملخص النسخة المراد استيرادها';

  @override
  String get portableCandidateBadge => 'مرشحة للاستبدال';

  @override
  String get portableCandidateDescription =>
      'سيتم استبدال الحسابات بالبيانات التالية بعد تأكيدك. تُحفظ نسخة الملف الأصلي دون تغيير قبل الاستبدال.';

  @override
  String get portableInfoRestaurantName => 'اسم المطعم في النسخة';

  @override
  String get portableInfoJournalsCount => 'عدد القيود اليومية';

  @override
  String get portableInfoReceiptsCount => 'عدد الإيصالات الموثقة';

  @override
  String get portableInfoCutoverDate => 'تاريخ بداية السجل المالي';

  @override
  String get portableInfoFileSize => 'حجم الملف';

  @override
  String portableBytes(int count) {
    return '$count بايت';
  }

  @override
  String get portableSchemaVersionLabel => 'إصدار النسخة';

  @override
  String get portableCoverageDays => 'الأيام';

  @override
  String get portableCoverageCategories => 'الفئات';

  @override
  String get portableCoverageProducts => 'المنتجات';

  @override
  String get portableCoverageStockEntries => 'حركات المخزون';

  @override
  String get portableCoverageSales => 'المبيعات';

  @override
  String get portableCoverageReturns => 'المرتجعات';

  @override
  String get portableCoverageSuppliers => 'الموردون';

  @override
  String get portableCoverageMaterials => 'المواد';

  @override
  String get portableCoverageInvoices => 'فواتير الشراء';

  @override
  String get portableCoveragePayments => 'الدفعات';

  @override
  String get portableCoverageDebts => 'الديون الإضافية';

  @override
  String get portableCoverageTransactions => 'حركات الصندوق';

  @override
  String get portableCoverageTransfers => 'التحويلات';

  @override
  String get portableCoverageWorkers => 'سجلات العمال السابقة';

  @override
  String get portableCoverageSavings => 'سجلات السلف السابقة';

  @override
  String get portableHeaderTitle => 'نسخة إضافية، وراحة بال';

  @override
  String get portableHeaderSubtitle =>
      'الحسابات تنحفظ تلقائياً على جهازك. احتفظ بنسخة إضافية بمكان مستقل.';

  @override
  String get portableBackupStatusTitle => 'حالة النسخ الاحتياطية';

  @override
  String get portableBackupStatusDesc => 'نسخة الحساب الكاملة على هذا الجهاز.';

  @override
  String get portableCurrentRestaurantLabel => 'اسم المطعم الحالي';

  @override
  String get portableJournalsLabel => 'سجلات القيود';

  @override
  String portableJournalsCount(int count) {
    return '$count قيد';
  }

  @override
  String get portableReceiptsLabel => 'الإيصالات الموثقة';

  @override
  String portableReceiptsCount(int count) {
    return '$count إيصال';
  }

  @override
  String get portablePreviewPreviousButton => 'معاينة النسخة السابقة';

  @override
  String get portableRefreshButton => 'تحديث الحالة';

  @override
  String get portableExportSectionTitle => 'تصدير نسخة احتياطية';

  @override
  String get portableExportSectionDesc =>
      'كل الحسابات والمبيعات والمخزن والإعدادات بملف واحد بصيغة الإصدار 12.';

  @override
  String get portableExportButton => 'تصدير نسخة';

  @override
  String get portableExportRetryButton => 'إعادة محاولة التصدير';

  @override
  String get portableImportSectionTitle => 'استيراد نسخة محفوظة';

  @override
  String get portableImportSectionDesc =>
      'يستبدل الحسابات الحالية بعد معاينتها وتأكيدك. نحفظ نسخة من البيانات الحالية قبل الاستبدال.';

  @override
  String get portableImportButton => 'استيراد نسخة';

  @override
  String get portableReopenFailureTitle => 'تعذر استئناف جلسة العمليات';

  @override
  String portableReopenFailureBody(String error) {
    return 'تعذر فتح جلسة العمليات بعد الاستيراد ($error). الحساب المحفوظ محمي بالكامل في وحدة التخزين ويمكن إعادة محاولة الفتح.';
  }

  @override
  String get portableReopenButton => 'إعادة فتح الجلسة';

  @override
  String get salesBreadcrumb => 'المبيعات / فاتورة جديدة';

  @override
  String get salesTitle => 'بيع جديد';

  @override
  String salesHeldButton(int count) {
    return 'الطلبات المعلقة · $count';
  }

  @override
  String get salesShortcutsHelpButton => 'اختصارات البيع';

  @override
  String get salesShortcutsHelpBody =>
      '⌘/Ctrl + K للبحث عن صنف. ⌘/Ctrl + Enter لتأكيد البيع النقدي. تبقى المدخلات عند تعذّر الحفظ.';

  @override
  String get salesCompactMode => 'عرض مدمج';

  @override
  String get salesPhotoMode => 'عرض الصور';

  @override
  String get salesReloadOrder => 'إعادة قراءة الطلب المحفوظ';

  @override
  String get salesSavingOrder => 'جارٍ حفظ الطلب';

  @override
  String get salesAllItems => 'كل الأصناف';

  @override
  String get salesSearchLabel => 'ابحث باسم الصنف أو رمزه...';

  @override
  String get salesNoItemsTitle => 'لا توجد أصناف';

  @override
  String get salesNoItemsMessage => 'جرّب تغيير البحث أو المجموعة.';

  @override
  String get salesNoTicketTitle => 'لا توجد فاتورة مفتوحة';

  @override
  String get salesNoTicketMessage => 'افتح الحسابات من الإعدادات لبدء البيع.';

  @override
  String salesInStockAndOrder(String stock, String inCart, String unit) {
    return 'بالمخزن $stock · بالطلب $inCart $unit';
  }

  @override
  String salesInOrder(String inCart, String unit) {
    return 'بالطلب $inCart $unit';
  }

  @override
  String salesAddItem(String name) {
    return 'إضافة $name';
  }

  @override
  String get salesOrderDetailsTitle => 'تفاصيل الطلب';

  @override
  String get salesSelectItemPrompt => 'اختر صنفاً لإضافته إلى الطلب.';

  @override
  String salesItemQuantityLabel(String item) {
    return 'كمية $item';
  }

  @override
  String get salesRemoveItemTooltip => 'إزالة الصنف';

  @override
  String salesPricePerUnit(String price) {
    return '$price د.ع / وحدة';
  }

  @override
  String salesSubtotal(String amount) {
    return 'المجموع: $amount د.ع';
  }

  @override
  String get salesOrderType => 'نوع الطلب';

  @override
  String get salesSaleDate => 'تاريخ البيع';

  @override
  String get salesDiscountIqd => 'خصم · د.ع';

  @override
  String get salesCheckoutGatedNote =>
      'تأكيد البيع غير متاح حتى تفعيل الحسابات المالية.';

  @override
  String get salesReverifySale => 'إعادة التحقق من البيع';

  @override
  String get salesConfirmCashSale => 'تأكيد البيع النقدي';

  @override
  String get salesHoldOrder => 'تعليق الطلب';

  @override
  String get salesClearTicket => 'تفريغ الفاتورة';

  @override
  String get salesClearConfirmTitle => 'تفريغ الفاتورة الحالية؟';

  @override
  String get salesClearConfirmBody =>
      'الأصناف غير المحفوظة ستُحذف؛ الطلبات المعلقة والفواتير المحفوظة تبقى كما هي.';

  @override
  String get salesClearNotConfirmed =>
      'لم يُؤكّد تفريغ الفاتورة؛ بقيت مدخلاتك.';

  @override
  String get salesSaveFailedKeepInput =>
      'تعذّر تأكيد الحفظ. بقيت مدخلاتك؛ أعد المحاولة.';

  @override
  String get salesCheckoutFailed =>
      'تعذّر تأكيد البيع؛ تحقق من الحالة قبل المحاولة.';

  @override
  String get salesSwapDefaultLabel => 'طلب معلق';

  @override
  String get salesErrArchivedProduct => 'احذف الصنف الموقوف من الطلب حتى تكمل.';

  @override
  String get salesErrInsufficientStock =>
      'كمية الطلب أكثر من المتوفر بتاريخ البيع؛ عدّل الكمية.';

  @override
  String get salesErrHeldLimit => 'وصلت إلى الحد الأقصى للطلبات المعلقة (40).';

  @override
  String get salesErrInvalidOrderType =>
      'اختار نوع طلب متاحاً قبل تأكيد البيع.';

  @override
  String get salesErrFinalizedTicket =>
      'هذه الفاتورة محفوظة؛ افتحها من سجل المبيعات.';

  @override
  String get salesErrCommitUnknown =>
      'تعذّر تأكيد الحفظ؛ أعد التحقق قبل تكرار العملية.';

  @override
  String get holdOrderTitle => 'تعليق الطلب';

  @override
  String get holdOrderSubtitle => 'احفظ الطلب وافتح طلباً جديداً.';

  @override
  String get holdOrderLabelField => 'اسم الطلب (اختياري)';

  @override
  String get holdOrderDiscardTitle => 'إهمال اسم الطلب؟';

  @override
  String get holdOrderDiscardBody =>
      'الطلب لم يُعلّق بعد؛ تبقى فاتورتك الحالية محفوظة.';

  @override
  String get holdOrderDiscardButton => 'إهمال التغييرات';

  @override
  String get holdOrderSubmit => 'تعليق وفتح طلب جديد';

  @override
  String get holdOrderReverify => 'إعادة التحقق من التعليق';

  @override
  String get holdOrderUnconfirmed =>
      'تعذّر تأكيد التعليق؛ أعد التحقق قبل المحاولة.';

  @override
  String get heldOrdersTitle => 'الطلبات المعلقة';

  @override
  String get heldOrdersEmptyTitle => 'ماكو طلبات معلقة';

  @override
  String get heldOrdersEmptyMessage =>
      'علّق طلباً من فاتورتك الحالية لتكمله لاحقاً.';

  @override
  String heldOrdersLineSummary(int count, String date) {
    return '$count أصناف · $date';
  }

  @override
  String heldOrdersDeleteButton(String label) {
    return 'حذف $label';
  }

  @override
  String get heldOrdersDeleteTitle => 'حذف الطلب المعلق؟';

  @override
  String heldOrdersDeleteBody(String label) {
    return 'سيُحذف $label من الطلبات المعلقة؛ لا يتغير أي بيع محفوظ.';
  }

  @override
  String get heldOrdersDeleteConfirm => 'حذف الطلب';

  @override
  String get heldOrdersReverifyDelete => 'إعادة التحقق من الحذف';

  @override
  String get heldOrdersReverifyAll => 'إعادة التحقق من الطلبات';

  @override
  String heldOrderAutoLabel(int number) {
    return 'طلب $number';
  }

  @override
  String get salePaidTitle => 'تم تأكيد البيع النقدي';

  @override
  String get salePaidBadge => 'مدفوع نقداً';

  @override
  String get salePaidMessage => 'الفاتورة محفوظة، والمخزن محدّث.';

  @override
  String get salePaidPrint => 'طباعة الوصل';

  @override
  String get salePaidDetails => 'تفاصيل الوصل';

  @override
  String get salePaidNewOrderClose => 'طلب جديد / إغلاق';

  @override
  String get salePaidGenerateFailed => 'تعذّر إنشاء الوصل. أعد المحاولة.';

  @override
  String get salePaidSentToPrint => 'تم إرسال الوصل للطباعة.';

  @override
  String get salePaidPdfOpened => 'تم فتح عرض PDF.';

  @override
  String get salePaidPdfShared => 'تم تسليم PDF للنظام.';

  @override
  String get salePaidPdfSaved => 'تم حفظ PDF.';

  @override
  String get salePaidCancelled => 'أُلغي الطلب؛ البيع محفوظ ولم يتكرر.';

  @override
  String get salePaidDeliveryFailed =>
      'تعذّر إرسال الوصل؛ أعد المحاولة بالنسخة نفسها.';

  @override
  String get salePaidDeliveryError => 'تعذّر إرسال الوصل؛ البيع محفوظ.';

  @override
  String get saleHistoryBreadcrumb => 'المبيعات / سجل الفواتير';

  @override
  String get saleHistoryTitle => 'سجل المبيعات';

  @override
  String get saleHistorySubtitle =>
      'الفواتير تحفظ سعر واسم الصنف وقت البيع، حتى لو عدّلته بعدين.';

  @override
  String get saleHistoryNewSale => 'بيع جديد';

  @override
  String get saleHistoryQueryLabel => 'رقم الفاتورة أو الصنف';

  @override
  String get saleHistoryStatusLabel => 'الحالة';

  @override
  String get saleHistoryStatusCompleted => 'مكتملة';

  @override
  String get saleHistoryStatusVoid => 'ملغاة';

  @override
  String get saleHistoryStatusPartialReturn => 'مرتجع جزئي';

  @override
  String get saleHistoryStatusFullReturn => 'مرتجعة بالكامل';

  @override
  String get saleHistoryPeriodToday => 'اليوم';

  @override
  String get saleHistoryPeriodMonth => 'هذا الشهر';

  @override
  String get saleHistoryInvalidFilter => 'تحقق من الفترة والتصفية المدخلة.';

  @override
  String get saleHistoryNetMovementTitle => 'صافي حركة المبيعات';

  @override
  String get saleHistoryNetMovementNote =>
      'بعد الخصم والإلغاءات والمرتجعات بتاريخها؛ ليس صافي الربح.';

  @override
  String saleHistoryCompletedCount(int count) {
    return '$count فواتير مكتملة';
  }

  @override
  String saleHistoryVoidCount(int count) {
    return '$count فواتير ملغاة';
  }

  @override
  String saleHistoryRefundedBadge(String amount) {
    return 'مرتجعات الفترة $amount د.ع';
  }

  @override
  String get saleHistoryReturnsSection => 'مرتجعات هذه الفترة';

  @override
  String get saleHistoryEmptyTitle => 'لا توجد فواتير';

  @override
  String get saleHistoryEmptyMessage => 'لا توجد مبيعات ضمن هذه التصفية.';

  @override
  String get saleHistoryViewReceipt => 'عرض الوصل';

  @override
  String get saleHistoryColReceipt => 'الفاتورة';

  @override
  String get saleHistoryColDate => 'التاريخ';

  @override
  String get saleHistoryColItems => 'الأصناف';

  @override
  String get saleHistoryColTotal => 'الإجمالي · د.ع';

  @override
  String get saleHistoryColStatus => 'الحالة';

  @override
  String get saleHistoryColAction => 'الوصل';

  @override
  String get saleHistorySortingUnavailable =>
      'ترتيب سجل المبيعات غير متاح حالياً';

  @override
  String get saleHistorySortingMessage =>
      'تعذّر تجهيز ترتيب الفواتير المحفوظة. بياناتك محفوظة، ويمكن فتح الوصل من مصدره.';

  @override
  String get saleHistoryNoAccountsTitle => 'لا توجد حسابات محفوظة';

  @override
  String get saleHistoryNoAccountsMessage => 'افتح الحسابات لعرض سجل المبيعات.';

  @override
  String get saleHistoryNotFound =>
      'تعذّر العثور على الفاتورة المحفوظة المطلوبة.';

  @override
  String get saleHistoryVoidReceiptTitle => 'فاتورة ملغاة';

  @override
  String get saleHistorySavedReceiptTitle => 'وصل بيع محفوظ';

  @override
  String get saleHistoryReturnItemsButton => 'إرجاع أصناف';

  @override
  String get saleHistoryVoidButton => 'إلغاء الوصل';

  @override
  String get saleHistoryPdfCreateFailed => 'تعذّر إنشاء PDF. أعد المحاولة.';

  @override
  String get saleHistoryActionCancelled => 'أُلغي الطلب؛ لم تتغير الفاتورة.';

  @override
  String get saleHistoryDeliveryFailed =>
      'تعذّر إكمال الطلب. أعد المحاولة بالنسخة نفسها.';

  @override
  String get saleHistoryDeliveryError =>
      'تعذّر إنشاء المستند أو إرساله. لم تتغير الفاتورة.';

  @override
  String saleHistoryReturnDateLine(String date) {
    return 'مرتجع $date';
  }

  @override
  String get saleHistoryRestocked => 'أعيد للمخزن';

  @override
  String get saleHistoryNotRestocked => 'بدون إعادة للمخزن';

  @override
  String saleHistoryVoidDialogTitle(String number) {
    return 'إلغاء فاتورة $number';
  }

  @override
  String get saleHistoryVoidDialogSubtitle =>
      'يرجع المخزون ويستبعد مبلغ الفاتورة من المبيعات.';

  @override
  String get saleHistoryVoidWarning =>
      'تأكد من إعادة المبلغ للزبون؛ يُعكس البيع بتاريخ الفاتورة الأصلي.';

  @override
  String get saleHistoryVoidReasonLabel => 'سبب الإلغاء';

  @override
  String get saleHistoryVoidReverify => 'إعادة التحقق من الإلغاء';

  @override
  String get saleHistoryVoidConfirm => 'إلغاء البيع وإرجاع الكمية';

  @override
  String saleReturnDialogTitle(String number) {
    return 'مرتجع فاتورة $number';
  }

  @override
  String get saleReturnDialogSubtitle =>
      'رد نقدي من اليومي مع حفظ الفاتورة الأصلية.';

  @override
  String get saleReturnDiscardTitle => 'إهمال التغييرات؟';

  @override
  String get saleReturnDiscardBody =>
      'المرتجع لم يُحفظ بعد؛ إغلاقه لا يغيّر الفاتورة.';

  @override
  String get saleReturnIntro =>
      'اختار الكمية المرتجعة. المبلغ محسوب بسعر البيع وبعد حصة الخصم؛ الفاتورة الأصلية تبقى محفوظة.';

  @override
  String saleReturnAvailable(String quantity, String unit) {
    return 'متاح للإرجاع $quantity $unit';
  }

  @override
  String saleReturnQtyLabel(String name) {
    return 'كمية $name';
  }

  @override
  String get saleReturnRestock => 'إعادة للمخزن';

  @override
  String get saleReturnRestockUntracked => 'إعادة للمخزن · غير متتبّع';

  @override
  String get saleReturnDateLabel => 'تاريخ المرتجع';

  @override
  String get saleReturnDateError => 'اختر تاريخاً من تاريخ البيع حتى اليوم.';

  @override
  String get saleReturnReasonLabel => 'سبب المرتجع';

  @override
  String get saleReturnEnterQtyPrompt => 'حدد كمية حتى يظهر المبلغ.';

  @override
  String saleReturnRefundAmount(String amount) {
    return 'المبلغ المطلوب رده: $amount د.ع';
  }

  @override
  String get saleReturnDailyCashNote =>
      'الرد من نقد اليومي بتاريخ المرتجع، ولا يخصم من القاصة.';

  @override
  String get saleReturnConfirmCheckbox =>
      'أؤكد رد المبلغ الظاهر للزبون من نقد اليومي';

  @override
  String get saleReturnUnavailable =>
      'تسجيل المرتجع غير متاح لهذا الحساب حالياً.';

  @override
  String get saleReturnReverify => 'إعادة التحقق من المرتجع';

  @override
  String get saleReturnSubmit => 'تسجيل المرتجع ورد المبلغ';

  @override
  String get saleReturnPreviewError =>
      'تحقق من الكميات المتاحة؛ لا يمكن إرجاع أكثر من المباع.';

  @override
  String get saleReturnInputError =>
      'تحقق من التاريخ والسبب والكميات قبل الحفظ.';

  @override
  String get saleReturnErrCashConfirm =>
      'أكد رد المبلغ الظاهر للزبون قبل الحفظ.';

  @override
  String get saleReturnErrNoJournal =>
      'لا يوجد قيد أصلي مؤهل لهذه الفاتورة؛ لم يُسجّل مرتجع.';

  @override
  String get saleReturnErrUnavailable =>
      'تسجيل المرتجع غير متاح لهذا الحساب حالياً.';

  @override
  String get saleReturnErrCommitUnknown =>
      'تعذّر تأكيد الحفظ. أعد التحقق؛ لا تكرر رد النقد للزبون.';

  @override
  String get saleReturnErrStale =>
      'تغيّرت الحسابات؛ أعد فتح الفاتورة من الحساب الحالي.';

  @override
  String get saleReturnErrGeneric =>
      'تعذّر حفظ المرتجع؛ بقيت مدخلاتك. تحقق من الكميات والتاريخ والسبب.';

  @override
  String get inventoryTitle => 'المخزن';

  @override
  String get inventorySubtitle =>
      'أصناف البيع وكمياتها. كل فاتورة محفوظة تخصم من المخزون تلقائياً.';

  @override
  String get inventoryLoading => 'جارٍ تحميل بيانات المخزن…';

  @override
  String get inventoryNoAccountsTitle => 'لا توجد حسابات محفوظة';

  @override
  String get inventoryNoAccountsMessage =>
      'افتح الإعدادات لإعداد الحسابات أو استيراد نسخة محفوظة.';

  @override
  String get inventoryEmptyMessage => 'ستظهر بيانات المخزن هنا عند توفرها.';

  @override
  String get inventoryAddProduct => 'إضافة صنف';

  @override
  String inventoryLowStockAlert(int count) {
    return '$count أصناف تحتاج تزويد';
  }

  @override
  String get inventoryShowLowStock => 'عرض النواقص';

  @override
  String get inventoryOpenSales => 'فتح المبيعات';

  @override
  String get inventorySearchLabel => 'بحث الأصناف';

  @override
  String get inventorySearchHint => 'ابحث بالاسم أو الرمز أو المجموعة…';

  @override
  String get inventoryStatusFilterLabel => 'الحالة';

  @override
  String get inventoryFilterActive => 'النشطة';

  @override
  String get inventoryFilterAll => 'الكل';

  @override
  String get inventoryFilterLow => 'مخزون قليل';

  @override
  String get inventoryFilterOut => 'نافد';

  @override
  String get inventoryFilterArchived => 'الموقوفة';

  @override
  String get inventoryGroupFilterLabel => 'المجموعة';

  @override
  String get inventoryFirstProductTitle => 'أضف أول صنف للمخزن';

  @override
  String get inventoryFirstProductMessage =>
      'سجّل الاسم وسعر البيع والكمية، ويصير جاهز للبيع.';

  @override
  String get inventoryNoMatchTitle => 'لا توجد أصناف مطابقة';

  @override
  String get inventoryNoMatchMessage =>
      'جرّب تغيير عبارة البحث أو اختيار حالة تصفية أخرى.';

  @override
  String get inventoryColProduct => 'الصنف / الرمز';

  @override
  String get inventoryColPrice => 'سعر البيع · د.ع';

  @override
  String get inventoryColAvailable => 'المتوفر';

  @override
  String get inventoryColStatus => 'الحالة';

  @override
  String get inventoryColActions => 'الإدارة';

  @override
  String get inventoryGeneralGroup => 'عام';

  @override
  String get inventoryUntracked => 'غير متتبّع';

  @override
  String get inventoryMovementButton => 'تزويد / تسوية';

  @override
  String get inventoryHistoryButton => 'الحركة';

  @override
  String inventoryPaginationCaption(int page, int pageCount, int total) {
    return 'صفحة $page من $pageCount (إجمالي $total صنف)';
  }

  @override
  String get inventoryFooterNote =>
      'المخزن يتتبّع أصناف البيع بوحدتها المحددة. مواد وفواتير الموردين مستقلة؛ استلام شراء أو تحويل مكوّنات إلى وجبات يُسجّل هنا كتزويد بالكمية الفعلية.';

  @override
  String inventoryCardPrice(String price) {
    return 'السعر: $price د.ع';
  }

  @override
  String inventoryCardAvailable(String quantity, String unit) {
    return 'المتوفر: $quantity $unit';
  }

  @override
  String get productStatusDisabled => 'موقوف';

  @override
  String get productStatusUntracked => 'بدون تتبّع';

  @override
  String get productStatusOut => 'نافد';

  @override
  String get productStatusLow => 'مخزون قليل';

  @override
  String get productStatusInStock => 'متوفر';

  @override
  String get productDialogAddTitle => 'إضافة صنف';

  @override
  String get productDialogEditTitle => 'تعديل الصنف';

  @override
  String get productDialogSubtitle =>
      'سعر البيع والكمية مستقلّان عن مواد الموردين.';

  @override
  String get productNameLabel => 'اسم الصنف';

  @override
  String get productCodeLabel => 'رمز الصنف / الباركود (اختياري)';

  @override
  String get productUnitLabel => 'الوحدة';

  @override
  String get productUnitLockedHelper => 'الوحدة ثابتة لوجود حركات سابقة';

  @override
  String get productGroupLabel => 'المجموعة (اختياري)';

  @override
  String get productPriceLabel => 'سعر البيع بالدينار · د.ع';

  @override
  String get productPhotoSectionTitle => 'صورة مرجعية للصنف';

  @override
  String productPhotoSelected(String label) {
    return 'الصورة المختارة: $label';
  }

  @override
  String get productPhotoNone => 'بدون صورة مرجعية';

  @override
  String productChoosePhotoTooltip(String label) {
    return 'اختيار صورة $label';
  }

  @override
  String get productNoPhoto => 'بدون صورة';

  @override
  String get productTrackStockLabel => 'تتبّع كمية هذا الصنف';

  @override
  String get productTrackStockLocked =>
      'التتبّع ثابت لوجود حركات أو مبيعات مسجلة.';

  @override
  String get productTrackStockHint =>
      'ألغِ التتبّع للوجبات التي لا تبيعها بكمية مخزنية محددة. بعد تسجيل حركة تبقى طريقة التتبّع ثابتة.';

  @override
  String get productOpeningQtyLabel => 'الكمية الافتتاحية';

  @override
  String get productOpeningDateLabel => 'تاريخ الكمية';

  @override
  String get productOpeningNoteDefault => 'كمية افتتاحية';

  @override
  String get productMinStockLabel => 'الحد الأدنى للمخزون';

  @override
  String get productMinStockLongLabel =>
      'تنبيه عند وصول الكمية إلى (الحد الأدنى للمخزون)';

  @override
  String get productRestoreAction => 'استعادة الصنف للبيع';

  @override
  String get productDisableAction => 'إيقاف الصنف مؤقتاً';

  @override
  String get productDisabledHint =>
      'الصنف موقوف حالياً ولا يظهر في شاشة البيع.';

  @override
  String get productActiveHint =>
      'إيقاف الصنف يخفيه من المبيعات مع الاحتفاظ بكافة سجلاته.';

  @override
  String get productErrNegativePrice => 'سعر البيع لا يمكن أن يكون سالباً.';

  @override
  String get productErrInvalidPrice =>
      'أدخل سعر بيع صحيحاً ضمن الحدود المسموحة.';

  @override
  String get productErrInvalidMinStock =>
      'أدخل حداً أدنى صحيحاً للمخزون ضمن الحدود المسموحة.';

  @override
  String get productErrInvalidOpeningDate =>
      'تاريخ الكمية الافتتاحية غير صالح.';

  @override
  String get productErrCancelled => 'تم إلغاء عملية الحفظ.';

  @override
  String get photoBeefKebab => 'كباب لحم';

  @override
  String get photoChickenKebab => 'كباب دجاج';

  @override
  String get photoGrilledChicken => 'دجاج مشوي';

  @override
  String get photoDulaimiya => 'دليمية';

  @override
  String get photoRedRice => 'تمن أحمر';

  @override
  String get photoAppetizers => 'مقبلات';

  @override
  String get photoWater => 'ماء';

  @override
  String get photoCola => 'مشروب غازي';

  @override
  String get stockMovementTitle => 'تزويد أو تسوية المخزون';

  @override
  String stockMovementSubtitle(String name, String quantity, String unit) {
    return '$name · المتوفر $quantity $unit';
  }

  @override
  String get stockKindRestock => 'تزويد';

  @override
  String get stockKindAdjustment => 'تسوية';

  @override
  String get stockKindLoss => 'تالف أو هدر';

  @override
  String get stockKindOpening => 'افتتاحي';

  @override
  String get stockKindReversal => 'عكس حركة';

  @override
  String get stockKindSale => 'بيع';

  @override
  String get stockKindReturn => 'مرتجع';

  @override
  String get stockMovementTypeLabel => 'نوع الحركة';

  @override
  String get stockMovementQtyPrompt => 'يرجى إدخال كمية الحركة.';

  @override
  String get stockMovementQtyAdjustmentLabel =>
      'الكمية (موجبة للزيادة أو سالبة للنقصان)';

  @override
  String get stockMovementQtyAdjustmentShort => 'الكمية (+ أو -)';

  @override
  String get stockMovementQtyAdjustmentHint => '+10 أو -5';

  @override
  String stockMovementQtyUnitLabel(String unit) {
    return 'الكمية ($unit)';
  }

  @override
  String get stockMovementInvalidDate =>
      'تاريخ الحركة غير صالح (استخدم صيغة YYYY-MM-DD).';

  @override
  String get stockMovementReasonRequired =>
      'سبب الحركة مطلوب عند التسوية أو تسجيل التالف.';

  @override
  String stockMovementLossPrefix(String notes) {
    return 'تالف: $notes';
  }

  @override
  String get stockMovementReasonLabel => 'سبب الحركة (مطلوب)';

  @override
  String get stockMovementHintLoss => 'مثال: تلف أثناء التحضير';

  @override
  String get stockMovementHintAdjustment => 'مثال: جرد فعلي';

  @override
  String get stockMovementHintRestock => 'استلام شراء أو تحويل داخلي';

  @override
  String get stockMovementInfoNote =>
      'هذه حركة كمية فقط؛ تسجيل قيمة الشراء أو دفع المورد يبقى في فواتير المشتريات والتسديدات.';

  @override
  String get stockHistoryTitle => 'حركة الصنف';

  @override
  String stockHistorySubtitle(
    String name,
    String date,
    String quantity,
    String unit,
  ) {
    return '$name · المتوفر حتى $date: $quantity $unit';
  }

  @override
  String get stockHistoryInfoBanner =>
      'الترتيب بتاريخ الحركة ثم وقت تسجيلها. الحركات المستقبلية موضحة؛ البيع الملغي ما ينخصم، والمرتجع يرجع فقط الكمية المختارة للمخزن.';

  @override
  String get stockHistoryEmptyTitle => 'لا توجد حركات مسجلة';

  @override
  String get stockHistoryEmptyMessage =>
      'لم يتم تسجيل أي حركة مخزنية أو مبيعات لهذا الصنف حتى الآن.';

  @override
  String get stockHistoryFutureBadge => 'حركة مستقبلية';

  @override
  String stockHistoryRunningBalance(String quantity, String unit) {
    return 'الرصيد: $quantity $unit';
  }

  @override
  String stockHistoryViewSale(String id) {
    return 'عرض البيع · $id';
  }

  @override
  String stockHistoryViewReturn(String id) {
    return 'عرض المرتجع · $id';
  }

  @override
  String get stockHistoryReverseAction => 'تصحيح الحركة';

  @override
  String get stockHistoryColDate => 'التاريخ';

  @override
  String get stockHistoryColMovement => 'الحركة';

  @override
  String get stockHistoryColBalanceAfter => 'الرصيد بعدها';

  @override
  String get stockHistoryColSource => 'المصدر / التفاصيل';

  @override
  String get stockHistoryColAction => 'الإجراء';

  @override
  String stockHistoryPagination(int page, int pageCount, int total) {
    return 'صفحة $page من $pageCount (إجمالي $total حركة)';
  }

  @override
  String get stockHistorySaleNotFound =>
      'تعذّر العثور على الفاتورة المحفوظة؛ أعد قراءة الحسابات.';

  @override
  String get stockHistorySaleOpenError => 'تعذّر فتح تفاصيل الفاتورة حالياً.';

  @override
  String get stockHistoryStaleReload =>
      'تغيّرت الحسابات؛ أعد قراءة حركة الصنف.';

  @override
  String get stockHistoryReturnSaleMissing =>
      'تعذّر العثور على الفاتورة الأصلية لهذا المرتجع.';

  @override
  String stockHistoryReversalDetail(String id, String note) {
    return 'تصحيح للحركة: $id$note';
  }

  @override
  String stockHistorySaleDetail(String id) {
    return 'فاتورة بيع رقم: $id';
  }

  @override
  String stockHistoryReturnDetail(String id) {
    return 'مرتجع بيع رقم: $id';
  }

  @override
  String get stockReversalTitle => 'تصحيح حركة المخزن';

  @override
  String get stockReversalEnterReason => 'يرجى إدخال سبب التصحيح.';

  @override
  String get stockReversalCancelled => 'تم إلغاء عملية التصحيح.';

  @override
  String stockReversalExplanation(String quantity, String date) {
    return 'نعكس كمية $quantity بتاريخها الأصلي $date، مع الاحتفاظ بالحركة الأصلية. بعدها تگدر تسجل الكمية الصحيحة.';
  }

  @override
  String get stockReversalReasonHint => 'مثال: خطأ في إدخال الكمية';

  @override
  String get stockReversalSubmit => 'تسجيل التصحيح';

  @override
  String get catalogErrMissingProduct => 'لم يتم العثور على الصنف.';

  @override
  String get catalogErrDuplicateProduct => 'رمز الصنف أو اسمه مسجل مسبقاً.';

  @override
  String get catalogErrStaleRevision =>
      'تغيّرت البيانات المحفوظة؛ أعد القراءة قبل المتابعة.';

  @override
  String get catalogErrBusy => 'عملية سابقة قيد التنفيذ؛ انتظر قليلاً.';

  @override
  String get catalogErrDisposed => 'تم إغلاق النموذج.';

  @override
  String get catalogErrInvalidOpening =>
      'الكمية الافتتاحية غير صالحة للصنف الجديد.';

  @override
  String get catalogErrMissingStockEntry =>
      'لم يتم العثور على حركة المخزون المطلوبة.';

  @override
  String get catalogErrInvalidReversal =>
      'تعذّر عكس الحركة؛ إما أنها عكست سابقاً أو تؤدي إلى رصيد مخزني سالب.';

  @override
  String get catalogErrInvalidQuantity => 'الكمية المدخلة غير صالحة.';

  @override
  String get catalogErrInsufficientStock =>
      'الرصيد المخزني لا يكفي لتسجيل هذه الحركة.';

  @override
  String get catalogErrCommitUnknown =>
      'تعذّر تأكيد الحفظ؛ أعد التحقق من الحسابات.';

  @override
  String get catalogErrInvalidPhoto => 'صورة الصنف المحددة غير مدعومة.';

  @override
  String get catalogErrRequiredName => 'اسم الصنف مطلوب.';

  @override
  String get catalogErrRequiredReason => 'سبب الحركة أو التصحيح مطلوب.';

  @override
  String get catalogErrZeroQuantity => 'يجب إدخال كمية غير صفرية.';

  @override
  String get catalogErrGeneric =>
      'تعذّر حفظ التغيير؛ بقيت مدخلاتك، أعد المحاولة.';

  @override
  String get dailyCashTitle => 'القاصة';

  @override
  String get dailyExpensesTitle => 'المصاريف اليومية';

  @override
  String get dailyPrevDayTooltip => 'اليوم السابق';

  @override
  String get dailyNextDayTooltip => 'اليوم التالي';

  @override
  String get dailyFixDateButton => 'تصحيح التاريخ';

  @override
  String get dailyReviewDayButton => 'مراجعة اليوم';

  @override
  String get dailyCashDirectButton => 'إيداع أو سحب مباشر';

  @override
  String get dailyAddExpenseButton => 'إضافة مصروف';

  @override
  String get dailyCategoriesButton => 'الخانات';

  @override
  String dailyCashBalanceHeading(String amount) {
    return 'رصيد القاصة: $amount';
  }

  @override
  String get dailyCashExternalMappingNote =>
      'الإيداع والسحب الخارجي يحتاجان حساباً مقابلاً معتمداً قبل الترحيل.';

  @override
  String get dailyCashTypeDeposit => 'إيداع';

  @override
  String get dailyCashTypeWithdrawal => 'سحب';

  @override
  String get dailyCashOrderingUnavailable =>
      'ترتيب حركات القاصة غير متاح حالياً. بيانات الحساب محفوظة.';

  @override
  String get dailyCashNoMovements => 'لا توجد حركات تطابق التصفية.';

  @override
  String dailyCashBalanceAfter(String amount) {
    return 'الرصيد بعد الحركة: $amount';
  }

  @override
  String get dailyCashEditTransferTooltip => 'تعديل التحويل';

  @override
  String get dailyCashEditMovementTooltip => 'تعديل الحركة';

  @override
  String get dailyCashOpenPaymentTooltip => 'فتح التسديد';

  @override
  String get dailyCashOpenExpenseTooltip => 'فتح المصروف';

  @override
  String dailyNetSalesLine(String amount) {
    return 'صافي التحصيل لليوم بعد المرتجعات: $amount';
  }

  @override
  String get dailyMetricDailySpent => 'مصروف اليومي';

  @override
  String get dailyMetricTotalBalance => 'الرصيد الكلي اليومي';

  @override
  String get dailyMetricExpensesTotal => 'مجموع مصروف اليومي';

  @override
  String get dailyEditTotalBalanceButton => 'تعديل الرصيد الكلي';

  @override
  String get dailyEditExpensesTotalButton => 'تعديل مجموع المصاريف';

  @override
  String get dailyDailyExpensesPanelTitle => 'مصاريف الرصيد اليومي';

  @override
  String get dailyCashboxExpensesPanelTitle => 'مصاريف القاصة';

  @override
  String get dailyNoExpensesForDay => 'لا توجد مصاريف لهذا اليوم.';

  @override
  String get dailyEditExpenseTooltip => 'تعديل المصروف';

  @override
  String get dailyCashboxExpensesTotalMetric => 'مجموع مصاريف القاصة';

  @override
  String get dailyRemainingCashMetric => 'الرصيد المتبقي من اليومي';

  @override
  String get dailyRecordRemainingButton => 'تسجيل الرصيد المتبقي';

  @override
  String get dailyTransferRemainingNote =>
      'التحويل للقاصة ينخصم من هذا الرصيد.';

  @override
  String get dailyTransferToCashboxButton => 'تحويل من رصيد اليوم';

  @override
  String get dailyChickenTitle => 'تتبّع الدجاج';

  @override
  String get dailyChickenSubtitle => 'أعداد فقط · خارج مجموع المصاريف';

  @override
  String dailyChickenUsed(String value) {
    return 'الدجاج المصروف: $value';
  }

  @override
  String dailyChickenLeft(String value) {
    return 'الدجاج المتبقي: $value';
  }

  @override
  String get dailyChickenEditButton => 'تعديل الأعداد';

  @override
  String get dailyReportExportRetryToast =>
      'تعذّر تصدير التقرير؛ بقي التقرير لإعادة المحاولة.';

  @override
  String get dailyReportPrepareFailedToast => 'تعذّر تجهيز التقرير.';

  @override
  String get dailyReportCollationFailedToast =>
      'التقرير غير متاح الآن؛ ترتيب السجلات يحتاج خدمة مقارنة معتمدة.';

  @override
  String get dailyPaymentNotFoundToast =>
      'تعذّر العثور على التسديد المحفوظ لهذه الحركة.';

  @override
  String get dailyPaymentNoteDebt => 'الديون';

  @override
  String dailyPaymentNoteInvoice(String number) {
    return 'قائمة $number';
  }

  @override
  String dailyPaymentNoteInvoiceDebt(String debt) {
    return ' · ديون $debt د.ع';
  }

  @override
  String dailyPaymentNoteLine(String supplier, String target) {
    return 'تسديد $supplier · $target';
  }

  @override
  String get dailyDefaultSupplierName => 'مورد';

  @override
  String get categoriesBreadcrumb => 'المصاريف / الخانات';

  @override
  String get categoriesTitle => 'الخانات';

  @override
  String get categoriesSubtitle =>
      'اختار لكل خانة رئيسية أو إضافية. أي تغيير ينحفظ تلقائياً.';

  @override
  String get categoriesAddButton => 'إضافة خانة';

  @override
  String get categoriesSaveFailedToast =>
      'تعذّر الحفظ. بقي التصنيف المحفوظ؛ أعد قراءة الحساب قبل المحاولة.';

  @override
  String get categoriesSaveFailedBanner =>
      'تعذّر حفظ التغيير؛ بقيت البيانات المحفوظة.';

  @override
  String get categoriesEmpty => 'لا توجد خانات. أضف خانة للبدء.';

  @override
  String get categoriesTypePrimary => 'رئيسية';

  @override
  String get categoriesTypeAdditional => 'إضافية';

  @override
  String get categoriesBuiltInLabel => 'خانة أصلية محفوظة';

  @override
  String get categoriesEditEnable => 'تعديل / تفعيل';

  @override
  String get categoriesEditDisable => 'تعديل / إيقاف';

  @override
  String get categoriesDialogEditTitle => 'تعديل خانة';

  @override
  String get categoriesDialogAddTitle => 'إضافة خانة';

  @override
  String get categoriesDialogHintText => 'اسم الخانة ينحفظ ويظهر بكل الأيام.';

  @override
  String get categoriesNameLabel => 'اسم الخانة';

  @override
  String get categoriesNamePlaceholder => 'مثلاً: الغاز، مشتريات، أجور...';

  @override
  String get categoriesTypeLabel => 'نوع الخانة';

  @override
  String get categoriesActiveToggle => 'الخانة مفعّلة';

  @override
  String get categoriesDialogFooterNote =>
      'كل خانة جديدة تقبل مبلغ وملاحظات اختيارية.';

  @override
  String get categoriesSaveButton => 'حفظ الخانة';

  @override
  String get categoriesSavingButton => 'جارٍ الحفظ...';

  @override
  String get categoriesErrInvalidName => 'أدخل اسم خانة صحيحاً (حتى ٨٠ حرفاً).';

  @override
  String get categoriesErrDuplicateName => 'اسم الخانة موجود مسبقاً.';

  @override
  String get categoriesErrGeneric =>
      'تعذّر الحفظ. بقيت مدخلاتك؛ أعد قراءة الحساب قبل المحاولة.';

  @override
  String get expenseDialogAddTitle => 'إضافة مصروف';

  @override
  String get expenseDialogEditTitle => 'تعديل مصروف';

  @override
  String get expenseDeleteTitle => 'حذف المصروف؟';

  @override
  String get expenseDeleteBody =>
      'سيُحذف المصروف من سجل اليوم. يبقى أثر التصحيح محفوظاً.';

  @override
  String get expenseDeleteButton => 'حذف المصروف';

  @override
  String get expenseDateLabel => 'التاريخ YYYY-MM-DD';

  @override
  String get expenseCategoryLabel => 'الخانة';

  @override
  String get expenseFundingLabel => 'مصدر الدفع';

  @override
  String get expenseFundingDaily => 'من الرصيد اليومي';

  @override
  String get expenseFundingCash => 'من القاصة';

  @override
  String get expenseFundingShared => 'مشترك';

  @override
  String get expenseDailyShareLabel => 'حصة اليومي · د.ع';

  @override
  String get expenseCashShareLabel => 'حصة القاصة · د.ع';

  @override
  String get expenseUneditableNote =>
      'التعديل المالي يحتاج قيداً أصلياً موثّقاً؛ لم تتغيّر البيانات.';

  @override
  String get expenseSaveButton => 'حفظ المصروف';

  @override
  String get expenseErrPending => 'لم يتأكد الحفظ؛ أعد التحقق بنفس العملية.';

  @override
  String get expenseErrGeneric =>
      'تعذّر الحفظ. راجع التاريخ والمبلغ وتوزيع الدفع وسبب التصحيح.';

  @override
  String get transferDialogAddTitle => 'تحويل من رصيد اليوم للقاصة';

  @override
  String get transferDialogEditTitle => 'تعديل إيداع الرصيد';

  @override
  String get transferDeleteTitle => 'حذف إيداع الرصيد؟';

  @override
  String get transferDeleteBody =>
      'يرجع المبلغ للرصيد اليومي. يبقى أثر التصحيح محفوظاً.';

  @override
  String transferFromDay(String date) {
    return 'من رصيد يوم $date';
  }

  @override
  String transferAvailableDaily(String amount) {
    return 'المتبقي المتاح من اليومي: $amount';
  }

  @override
  String get transferOneStepNote =>
      'ينضاف للقاصة وينخصم من الرصيد المتبقي بعملية واحدة.';

  @override
  String get transferAmountLabel => 'مبلغ الإيداع · د.ع';

  @override
  String get transferUneditableNote =>
      'هذا السجل ما عنده قيد أصلي مؤهل للتصحيح.';

  @override
  String get transferDeleteButton => 'حذف الإيداع';

  @override
  String get transferConfirmButton => 'تأكيد الإيداع';

  @override
  String get transferSaveEditButton => 'حفظ التعديل';

  @override
  String get transferErrPending => 'لم يتأكد الحفظ؛ أعد التحقق بنفس العملية.';

  @override
  String get transferErrGeneric =>
      'تعذّر الحفظ. راجع المبلغ المتاح وسبب التصحيح.';

  @override
  String get registerRemainingTitle => 'الرصيد المتبقي';

  @override
  String get registerBalanceTitle => 'الرصيد الكلي';

  @override
  String get registerTotalTitle => 'مجموع المصاريف';

  @override
  String registerSubtitle(String date) {
    return 'سجل يوم $date';
  }

  @override
  String get registerAutomaticLabel => 'اعتماد مجموع الخانات تلقائياً';

  @override
  String get registerRemainingAmountLabel => 'المبلغ المتبقي · د.ع';

  @override
  String get registerManualTotalLabel => 'المجموع اليدوي · د.ع';

  @override
  String get registerBalanceAmountLabel => 'الرصيد الكلي لليومي · د.ع';

  @override
  String get registerRemainingHelp =>
      'سجّل الباقي الفعلي بعد المصاريف المسجّلة حالياً. التغييرات اللاحقة في المصاريف والمبيعات والتحويلات تعدّل الباقي تلقائياً.';

  @override
  String get registerBalanceHelp =>
      'يبقى الرصيد المسجّل ثابتاً بعد الإيداع، ولا يغيّر أي حساب آخر.';

  @override
  String get registerTotalHelp =>
      'المجموع اليدوي يبقى ثابتاً حتى تغيّره أو ترجع للحساب التلقائي.';

  @override
  String get registerClearBalanceButton => 'إزالة الرصيد المسجّل';

  @override
  String get registerSaveButton => 'حفظ التغيير';

  @override
  String get registerErrPending => 'لم يتأكد الحفظ؛ أعد التحقق قبل أي تغيير.';

  @override
  String get registerErrGeneric =>
      'تعذّر الحفظ. راجع المبلغ وسبب التصحيح ثم أعد المحاولة.';

  @override
  String get registerErrComplete => 'تعذّر إكمال الحفظ. بقيت مدخلاتك.';

  @override
  String get dayDateTitle => 'تصحيح تاريخ اليوم';

  @override
  String get dayDateSubtitle =>
      'نقل سجل يوم أو فترة بالتواريخ مع حفظ أثر التصحيح.';

  @override
  String get dayDateFromLabel => 'اليوم الأصلي · YYYY-MM-DD';

  @override
  String get dayDateRangeToggle => 'تصحيح فترة أيام';

  @override
  String get dayDateRangeEndLabel => 'نهاية الفترة · YYYY-MM-DD';

  @override
  String get dayDateToLabel => 'التاريخ الجديد لأول يوم · YYYY-MM-DD';

  @override
  String get dayDatePreviewTitle => 'معاينة نقل الأيام';

  @override
  String dayDatePreviewMore(int count) {
    return 'ومعها $count يوم ضمن الفترة.';
  }

  @override
  String get dayDatePreviewPrompt =>
      'اختر يوماً مسجّلاً وتاريخاً جديداً لعرض المعاينة.';

  @override
  String get dayDateScopeNote =>
      'يشمل سجل اليوم ومصاريفه والتسديدات والتحويلات والحركات المباشرة المؤهلة. تبقى تواريخ المبيعات والفواتير المستقلة كما سُجّلت.';

  @override
  String get dayDateConfirmButton => 'تأكيد تصحيح التاريخ';

  @override
  String get dayDateErrConfirm =>
      'تعذّر تأكيد تصحيح التاريخ. بقيت المدخلات؛ لا يمكن نقل سجل مالي بلا قيده الأصلي أو دمج يومين مسجّلين.';

  @override
  String get dayDateErrInput =>
      'راجع التواريخ وسبب التصحيح. يجب اختيار يوم مسجّل وتاريخ جديد خالٍ من التعارض.';

  @override
  String get cashAdjustmentAddTitle => 'حركة مباشرة للقاصة';

  @override
  String get cashAdjustmentEditTitle => 'تعديل حركة القاصة';

  @override
  String get cashAdjustmentSubtitle => 'إيداع أو سحب مباشر بتاريخ وملاحظة.';

  @override
  String get cashAdjustmentDeleteTitle => 'حذف حركة القاصة؟';

  @override
  String get cashAdjustmentDeleteBody =>
      'يُحفظ سبب الحذف ويُعكس أثر الحركة الأصلية.';

  @override
  String get cashAdjustmentDeleteButton => 'حذف الحركة';

  @override
  String get cashAdjustmentUnmapped =>
      'الحفظ غير متاح حتى تحديد المعالجة المحاسبية المعتمدة لهذه الحركة.';

  @override
  String get cashAdjustmentIneligible =>
      'لا يوجد قيد أصلي مؤهل لتصحيح هذه الحركة. بياناتها محفوظة للعرض.';

  @override
  String get cashAdjustmentTypeLabel => 'الحركة';

  @override
  String get cashAdjustmentSaveButton => 'حفظ الحركة';

  @override
  String get cashAdjustmentReverifyButton => 'إعادة التحقق من الحركة';

  @override
  String get cashAdjustmentErrPending =>
      'تعذّر تأكيد الحفظ. أعد التحقق من الحركة نفسها قبل أي محاولة أخرى.';

  @override
  String get cashAdjustmentErrFailed =>
      'لم تُحفظ الحركة. تحقق من البيانات وأهلية الحركة الأصلية ثم أعد المحاولة.';

  @override
  String get cashAdjustmentErrPrepare =>
      'تعذّر إعداد الحركة. تحقق من التاريخ والمبلغ وسبب التصحيح.';

  @override
  String get chickenDialogTitle => 'تتبّع الدجاج';

  @override
  String chickenDialogSubtitle(String date) {
    return 'أعداد يوم $date';
  }

  @override
  String get chickenUsedLabel => 'الدجاج المصروف';

  @override
  String get chickenLeftLabel => 'الدجاج المتبقي';

  @override
  String get chickenNote =>
      'الأعداد للتتبّع فقط وما تدخل بمجموع المصاريف. المتبقي يتسجل حسب العدد اللي تحدده.';

  @override
  String get chickenVerifySaveButton => 'التحقق من الحفظ';

  @override
  String get chickenErrUnavailable =>
      'الحفظ غير متاح الآن. أكمل العملية المعلقة أو حدّث الحساب ثم حاول مرة أخرى.';

  @override
  String get chickenErrPending =>
      'لم يتأكد الحفظ. أعد القراءة للتحقق قبل أي تعديل.';

  @override
  String get chickenErrFailed =>
      'تعذّر الحفظ. راجع الأعداد أو أعد فتح النافذة بعد تحديث الحساب.';

  @override
  String get statementTitle => 'كشف الحساب';

  @override
  String get statementSubtitle =>
      'راجع مصروفاتك خلال الفترة، واختار الخانة ومصدر الدفع لمعرفة أين يذهب المبلغ.';

  @override
  String get statementFilterTitle => 'تصفية الكشف';

  @override
  String get statementFilterHint =>
      'الترتيب يبين أعلى الخانات صرفاً ضمن اختياراتك.';

  @override
  String get statementCategoryLabel => 'الخانة';

  @override
  String get statementAllCategories => 'كل الخانات';

  @override
  String get statementFundingLabel => 'مصدر الدفع';

  @override
  String get statementFundingDaily => 'اليومي';

  @override
  String get statementFundingCash => 'القاصة';

  @override
  String get statementTotalFiltered => 'المجموع حسب الفلتر';

  @override
  String get statementDailyShare => 'حصة اليومي';

  @override
  String get statementCashShare => 'حصة القاصة';

  @override
  String get statementItemCount => 'عدد البنود';

  @override
  String statementActiveRange(String from, String to) {
    return 'الفترة المعروضة: $from — $to · التصفية تتغير بعد التطبيق';
  }

  @override
  String get statementRangeStart => 'بداية السجل';

  @override
  String get statementRangeEnd => 'نهاية السجل';

  @override
  String get statementTopCategoriesTitle => 'أعلى المصاريف حسب الخانة';

  @override
  String get statementNoExpensesInRange => 'لا توجد مصروفات ضمن هذه الفترة.';

  @override
  String get statementMovementsTitle => 'تفاصيل الحركات';

  @override
  String get statementNoExpensesInView => 'ماكو مصاريف مسجلة ضمن هذا العرض.';

  @override
  String get statementExpenseDetailTitle => 'تفاصيل المصروف';

  @override
  String statementOriginalAmount(String amount) {
    return 'المبلغ الأصلي: $amount د.ع';
  }

  @override
  String statementFundingSplit(String daily, String cash) {
    return 'توزيع الدفع: $daily يومي · $cash قاصة';
  }

  @override
  String get statementInvalidPeriod => 'اختار فترة صحيحة للتقرير.';

  @override
  String get dayReviewTitle => 'مراجعة اليوم';

  @override
  String get dayReviewIntro =>
      'مراجعة سريعة للسجل، بدون إقفال اليوم أو تغيير الحسابات. علامات المراجعة مؤقتة لهذه النافذة.';

  @override
  String get dayReviewCheckExpenses => 'راجعت المبيعات والمصاريف';

  @override
  String get dayReviewNetSales => 'صافي حركة المبيعات';

  @override
  String get dayReviewReturnsOnDay => 'المرتجعات بتاريخ اليوم';

  @override
  String get dayReviewDailySpent => 'مصروف اليومي';

  @override
  String get dayReviewCashSpent => 'مصروف القاصة';

  @override
  String get dayReviewNotNetProfitNote => 'هذه مبالغ السجل، مو صافي الربح.';

  @override
  String get dayReviewCheckRemaining => 'عدّيت الباقي الفعلي';

  @override
  String get dayReviewRemainingUnrecorded => 'الباقي غير مسجّل بعد';

  @override
  String dayReviewRemainingRecorded(String amount) {
    return '$amount مسجّل. لا تضيف المبيعات مرة ثانية إلى العد الفعلي.';
  }

  @override
  String get dayReviewRecordRemainingButton => 'تسجيل الباقي ومعاينة الإجمالي';

  @override
  String get dayReviewTransferOptional => 'تحويل للقاصة · اختياري';

  @override
  String get dayReviewTransferHint => 'يخصم من اليومي ويضيف للقاصة مرة واحدة.';

  @override
  String get dayReviewKeepReport => 'احتفظ بالتقرير';

  @override
  String get dayReviewExportDailyPdf => 'تصدير مصاريف اليوم PDF';

  @override
  String get reportPrepareFailed =>
      'تعذّر إعداد التقرير على هذا الجهاز. بياناتك المحفوظة لم تتغير.';

  @override
  String get reportGenerateFailed => 'تعذّر إنشاء التقرير. أعد المحاولة.';

  @override
  String get reportDelivered => 'تم تسليم الملف للنظام.';

  @override
  String get reportCancelled => 'أُلغيت العملية.';

  @override
  String get reportActionFailed =>
      'تعذّر تأكيد العملية. التقرير المحفوظ لم يتغير.';

  @override
  String get reportNoRows => 'لا توجد سجلات ضمن هذا العرض.';

  @override
  String get pdfViewerNoPage => 'لا توجد صفحة بهذا الرقم.';

  @override
  String get pdfViewerLoadFailed => 'تعذّر فتح صفحة التقرير. أعد المحاولة.';

  @override
  String pdfViewerPageNumber(int page) {
    return 'صفحة $page';
  }

  @override
  String partiesBreadcrumb(String section) {
    return 'الموردون / $section';
  }

  @override
  String get partiesNoAccountsTitle => 'لا توجد حسابات محفوظة';

  @override
  String get partiesNoAccountsMessage =>
      'افتح الحسابات لعرض الموردين والمشتريات.';

  @override
  String get partiesAddMaterialButton => 'إضافة مادة';

  @override
  String get partiesRecordPaymentButton => 'تسجيل تسديد';

  @override
  String get partiesAddInvoiceButton => 'إضافة فاتورة';

  @override
  String get partiesAddSupplierButton => 'إضافة مورد';

  @override
  String get partiesReverifyLastOp => 'إعادة التحقق من العملية السابقة';

  @override
  String get partiesSearchMaterials => 'بحث المواد';

  @override
  String get partiesSearchSupplierOrNote => 'بحث المورد أو الملاحظة';

  @override
  String get partiesMaterialSortingUnavailable =>
      'ترتيب أسماء المواد غير متاح حالياً.';

  @override
  String get partiesMaterialFilterLabel => 'المادة في القوائم';

  @override
  String get partiesAllMaterials => 'كل المواد';

  @override
  String get partiesSupplierFilterLabel => 'المورد في القوائم';

  @override
  String get partiesAllSuppliers => 'كل الموردين';

  @override
  String get partiesInvalidDates => 'تحقق من التواريخ المدخلة.';

  @override
  String get partiesShowArchived => 'عرض الموقوفة';

  @override
  String partiesMaterialRateLine(
    String unit,
    String carton,
    String piece,
    String archived,
  ) {
    return '$unit · كارتون $carton / قطعة $piece د.ع$archived';
  }

  @override
  String get partiesArchivedSuffix => ' · موقوفة';

  @override
  String get partiesEditMaterial => 'تعديل المادة';

  @override
  String get partiesNoMaterialsTitle => 'لا توجد مواد محفوظة';

  @override
  String get partiesNoMaterialsMessage =>
      'أضف مادة وأسعارها الافتراضية لاستخدامها مع الموردين.';

  @override
  String get partiesNoSuppliersTitle => 'لا يوجد موردون';

  @override
  String get partiesNoSuppliersMessage => 'أضف مورداً لبدء قوائم المشتريات.';

  @override
  String get partiesChooseSupplier => 'اختار المورد';

  @override
  String partiesCurrentBalanceOwed(String amount) {
    return 'الرصيد الحالي عليك: $amount د.ع';
  }

  @override
  String get partiesEditSupplier => 'تعديل المورد';

  @override
  String get partiesNewInvoice => 'قائمة جديدة';

  @override
  String get partiesTabInvoices => 'القوائم';

  @override
  String get partiesTabDebts => 'الديون';

  @override
  String get partiesTabMaterials => 'كتالوج المواد المشترك';

  @override
  String get partiesTabLedger => 'كشف الحساب';

  @override
  String get partiesLedgerSortingUnavailable =>
      'كشف الحساب المرتّب غير متاح حالياً. بياناتك محفوظة.';

  @override
  String partiesLedgerRowBalances(String before, String balance) {
    return 'الرصيد السابق $before · الرصيد $balance';
  }

  @override
  String get partiesReverifyOpening => 'إعادة التحقق من تعديل الدين الافتتاحي';

  @override
  String get partiesOpeningAdjustmentsTitle => 'تعديلات الدين الافتتاحي';

  @override
  String partiesOpeningAdjustmentRange(String before, String after) {
    return 'من $before إلى $after د.ع';
  }

  @override
  String get partiesOpeningHistoryError =>
      'تعذر التحقق من سجل تعديلات الدين الافتتاحي. السجلات الحالية محفوظة.';

  @override
  String get partiesDebtsSortingUnavailable =>
      'ترتيب الديون غير متاح حالياً. بياناتك محفوظة.';

  @override
  String get partiesAdditionalDebtMappingNote =>
      'حفظ الديون الإضافية يتطلب حساباً مقابلاً معتمداً. السجلات الحالية محفوظة.';

  @override
  String get partiesAddDebtButton => 'إضافة دين';

  @override
  String get partiesReverifyDebtButton => 'إعادة التحقق من الدين السابق';

  @override
  String get partiesEditDebtButton => 'تعديل الدين';

  @override
  String get partiesDeleteDebtButton => 'حذف الدين';

  @override
  String get partiesDebtVerified => 'تم التحقق من حفظ الدين.';

  @override
  String get partiesDebtRetryPrompt =>
      'تعذّر التحقق؛ أعد المحاولة بالعملية نفسها.';

  @override
  String get partiesDebtDeleteTitle => 'حذف الدين';

  @override
  String get partiesDebtAddTitle => 'إضافة دين';

  @override
  String get partiesDebtEditTitle => 'تعديل الدين';

  @override
  String get partiesDebtDeleteConfirm => 'تأكيد حذف الدين';

  @override
  String get partiesDebtSaveButton => 'حفظ الدين';

  @override
  String get partiesDebtUnmappedPreview =>
      'الحفظ غير متاح قبل اعتماد الحساب المقابل للدين. لا تتغيّر حساباتك من هذه المعاينة.';

  @override
  String get partiesDebtDateLabel => 'تاريخ الدين';

  @override
  String get partiesDebtAmountLabel => 'مبلغ الدين';

  @override
  String get partiesDebtNoteLabel => 'ملاحظة الدين';

  @override
  String get partiesInvoicesSortingUnavailable =>
      'ترتيب قوائم المشتريات غير متاح حالياً. بياناتك محفوظة.';

  @override
  String get partiesNoInvoicesTitle => 'لا توجد قوائم';

  @override
  String get partiesNoInvoicesMessage => 'أضف قائمة للمورد أو غيّر التصفية.';

  @override
  String partiesInvoiceRowSummary(
    String date,
    String total,
    String paid,
    String due,
  ) {
    return '$date · القيمة $total · المسدّد $paid · المتبقي $due د.ع';
  }

  @override
  String get partiesSavedInvoiceLines => 'بنود القائمة المحفوظة';

  @override
  String partiesInvoiceLineDetail(
    String cartons,
    String pieces,
    String cartonPrice,
    String piecePrice,
  ) {
    return 'كارتون $cartons · كمية الوحدة $pieces\nسعر الكارتون $cartonPrice / الوحدة $piecePrice';
  }

  @override
  String get partiesInvoiceDetailsEditButton => 'تفاصيل وتعديل القائمة';

  @override
  String get partiesDeleteInvoiceButton => 'حذف القائمة';

  @override
  String get partiesAnalysisSortingUnavailable =>
      'تحليل المشتريات المرتّب غير متاح حالياً. بياناتك محفوظة.';

  @override
  String get partiesAnalysisTitle => 'تحليل المشتريات';

  @override
  String partiesAnalysisUnitLine(
    String name,
    String unit,
    String cartons,
    String pieces,
  ) {
    return '$name · $unit: $cartons كارتون · $pieces $unit';
  }

  @override
  String partiesAnalysisTotalsLine(String amount, int count) {
    return 'المبلغ الكلي $amount د.ع · عدد الفواتير $count';
  }

  @override
  String get partiesPriceChangesTitle => 'تغيّر الأسعار';

  @override
  String get partiesPriorPrices => 'الأسعار السابقة';

  @override
  String get partiesNextPrices => 'الأسعار التالية';

  @override
  String get partiesPriceChangeHint =>
      'تغيّر السعر يظهر بعد تسجيل أكثر من شراء للمادة بأسعار مختلفة.';

  @override
  String partiesPriceChangeDetail(
    String cartonPrice,
    String piecePrice,
    String cartonDelta,
    String pieceDelta,
  ) {
    return 'سعر الكارتون $cartonPrice · سعر القطعة $piecePrice\nالتغيّر $cartonDelta للكارتون · $pieceDelta للقطعة';
  }

  @override
  String get partiesPaymentsSortingUnavailable =>
      'ترتيب التسديدات غير متاح حالياً. بياناتك محفوظة.';

  @override
  String get partiesNoPaymentsTitle => 'لا توجد تسديدات';

  @override
  String get partiesNoPaymentsMessage => 'تظهر هنا الدفعات المحفوظة للموردين.';

  @override
  String get partiesPaymentReceiptPdf => 'وصل PDF';

  @override
  String get partiesEditPaymentButton => 'تعديل التسديد';

  @override
  String get partiesDeletePaymentButton => 'حذف التسديد';

  @override
  String get partiesPaymentOpenError =>
      'تعذّر فتح التسديد المحفوظ؛ أعد التحقق من مصدر الحركة.';

  @override
  String get partiesSupplierAddTitle => 'إضافة مورد';

  @override
  String get partiesSupplierEditTitle => 'تعديل المورد';

  @override
  String get partiesSupplierNameLabel => 'اسم المورد';

  @override
  String get partiesPhoneLabel => 'الهاتف';

  @override
  String get partiesExpenseCategoryLabel => 'خانة المصروف';

  @override
  String get partiesDisableSupplier => 'إيقاف اختيار المورد بالقوائم الجديدة';

  @override
  String get partiesOpeningDebtLabel => 'الديون السابقة عند تسجيل المورد';

  @override
  String get partiesOpeningReasonLabel => 'سبب تعديل الدين الافتتاحي';

  @override
  String get partiesOpeningDebtHint =>
      'تعديل الدين الافتتاحي لا يغيّر النقد أو سجل المصروفات المدفوعة. يلزم سبب للتعديل.';

  @override
  String get partiesOpeningAuditHint =>
      'تُصحّح أرصدة الافتتاح بتعديل موثّق، ولا يشملها التراجع السريع.';

  @override
  String get partiesOpeningPathRequired =>
      'تغيير الدين الافتتاحي يتطلب مسار الأرصدة الافتتاحية المتحقّق منها. هذا النموذج يحفظ بيانات المورد فقط.';

  @override
  String get partiesMaterialAddTitle => 'إضافة مادة مشتركة';

  @override
  String get partiesMaterialEditTitle => 'تعديل مادة مشتركة';

  @override
  String get partiesMaterialNameLabel => 'اسم المادة';

  @override
  String get partiesMaterialUnitLabel => 'وحدة القياس';

  @override
  String get partiesCartonPriceLabel => 'سعر الكارتون · د.ع';

  @override
  String get partiesPiecePriceLabel => 'سعر القطعة · د.ع';

  @override
  String get partiesDisableMaterial => 'إيقاف اختيار المادة بالفواتير الجديدة';

  @override
  String get partiesMaterialDefaultPriceHint =>
      'تعديل السعر الافتراضي لا يغيّر أي فاتورة محفوظة؛ كل فاتورة تحتفظ بأسعارها وقت تسجيلها.';

  @override
  String get partiesInvoiceNewTitle => 'قائمة جديدة';

  @override
  String get partiesInvoiceEditTitle => 'تفاصيل وتعديل القائمة';

  @override
  String get partiesInvoiceSaveWithPay => 'حفظ القائمة والتسديد';

  @override
  String get partiesInvoiceSave => 'حفظ القائمة';

  @override
  String get partiesSupplierLabel => 'المورد';

  @override
  String get partiesInvoiceNumberLabel => 'رقم القائمة';

  @override
  String get partiesInvoiceDateLabel => 'تاريخ القائمة';

  @override
  String get partiesInvoiceLinesTitle => 'مواد القائمة';

  @override
  String get partiesSavedMaterialLabel => 'مادة محفوظة';

  @override
  String get partiesQtyPiecesLabel => 'الكمية قطعة';

  @override
  String get partiesCartonSectionTitle => 'كارتون / وحدة القياس';

  @override
  String get partiesQtyCartonsLabel => 'الكمية كارتون';

  @override
  String partiesLineTotal(String total) {
    return 'المبلغ الكلي: $total';
  }

  @override
  String get partiesRemoveLineButton => 'إزالة المادة';

  @override
  String get partiesAddLineButton => 'إضافة مادة';

  @override
  String get partiesFractionHint =>
      'الكمية تقبل كسوراً حتى 3 خانات؛ مبلغ المادة يقرّب لأقرب دينار.';

  @override
  String partiesInvoiceTotal(String amount) {
    return 'مجموع القائمة: $amount د.ع';
  }

  @override
  String get partiesPayNowLabel => 'التسديد الآن · صفر إذا آجل';

  @override
  String get partiesPaymentSourceLabel => 'مصدر التسديد';

  @override
  String get partiesSourceDaily => 'اليومي';

  @override
  String get partiesSourceCash => 'القاصة';

  @override
  String get partiesSourceShared => 'مشترك';

  @override
  String get partiesFromDailyLabel => 'من اليومي';

  @override
  String get partiesFromCashLabel => 'من القاصة';

  @override
  String get partiesEditPaymentsElsewhereNote =>
      'التسديدات المسجّلة تتعدّل من كشف الحساب أو التسديدات.';

  @override
  String get partiesPostingUnavailableNote =>
      'الحفظ المالي غير متاح حالياً؛ البيانات المحفوظة تبقى دون تغيير.';

  @override
  String get partiesPaymentNewTitle => 'تسجيل تسديد';

  @override
  String get partiesPaymentEditTitle => 'تعديل التسديد';

  @override
  String get partiesPaymentSaveButton => 'حفظ التسديد';

  @override
  String get partiesInvoiceOrDebtLabel => 'القائمة / الديون';

  @override
  String get partiesDebtOption => 'الديون';

  @override
  String get partiesPaymentAmountLabel => 'مبلغ التسديد';

  @override
  String get partiesPaymentDateLabel => 'تاريخ التسديد';

  @override
  String get partiesPaymentCategoryLabel => 'خانة المصروف عند التسديد';

  @override
  String get partiesPaymentLockedNote =>
      'الحفظ المالي غير متاح حالياً؛ التسديد المحفوظ يبقى دون تغيير.';

  @override
  String partiesPaymentAllocationExisting(
    String invoiceAmount,
    String debtAmount,
  ) {
    return '\nمن القائمة: $invoiceAmount د.ع · من الديون: $debtAmount د.ع';
  }

  @override
  String get partiesPaymentAllocationInvalid =>
      '\nأدخل مبلغاً ومصدر دفع صالحين ضمن المتاح.';

  @override
  String partiesPaymentAvailability(
    String due,
    String debt,
    String max,
    String allocation,
  ) {
    return 'المتبقي من القائمة: $due د.ع · الديون المتاحة: $debt د.ع\nأقصى مبلغ متاح للتسديد: $max د.ع$allocation';
  }

  @override
  String get partiesPaymentEnterDatePrompt =>
      'أدخل تاريخاً صحيحاً لعرض المبلغ المتاح.';

  @override
  String get partiesDeleteInvoiceTitle => 'حذف القائمة';

  @override
  String get partiesDeletePaymentTitle => 'حذف التسديد';

  @override
  String get partiesDeleteInvoiceBlockedNote =>
      'لا يمكن حذف قائمة لها تسديدات مرتبطة؛ احذف أو عدّل التسديد أولاً.';

  @override
  String get partiesDeletePaymentEffectNote =>
      'الحذف يعيد مبلغ التسديد إلى مصدره ويحفظ أثر التصحيح.';

  @override
  String get partiesErrUnmappedGap =>
      'الحساب المقابل للدين لم يُعتمد بعد؛ لم تتغيّر الحسابات.';

  @override
  String get partiesErrOpeningUnderfunds =>
      'الدين بعد التعديل لا يغطي الدفعات المحفوظة؛ لم تتغيّر الحسابات.';

  @override
  String get partiesErrUnmappedOpeningEquity =>
      'حساب الرصيد الافتتاحي لم يُعتمد بعد؛ لم تتغيّر الحسابات.';

  @override
  String get partiesErrInvalidOpeningHistory =>
      'تعذر التحقق من تعديلات الدين الافتتاحي. السجلات الحالية محفوظة.';

  @override
  String get partiesErrCrossCutover =>
      'هذا السجل السابق لا يملك قيداً أصلياً متحققاً منه؛ التصحيح غير متاح.';

  @override
  String get reportFactHeaderItem => 'البيان';

  @override
  String get reportFactHeaderValue => 'القيمة';

  @override
  String get reportFundingDaily => 'الرصيد اليومي';

  @override
  String get reportFundingCash => 'القاصة';

  @override
  String reportFundingShared(String daily, String cash) {
    return 'مشترك · يومي $daily · قاصة $cash';
  }

  @override
  String get reportDailyTitle => 'فاتورة المصاريف اليومية';

  @override
  String get reportDailyTotalExpenses => 'مجموع المصاريف';

  @override
  String get reportDailyRecordedBalance => 'الرصيد الكلي';

  @override
  String get reportDailyRemainingCash => 'الرصيد المتبقي من اليومي';

  @override
  String get reportDailyFromDaily => 'من اليومي';

  @override
  String get reportDailyTransferredToCashbox => 'المودع من اليومي بالقاصة';

  @override
  String get reportDailyChickenUsed => 'الدجاج المصروف';

  @override
  String get reportDailyChickenLeft => 'الدجاج المتبقي';

  @override
  String get reportDailyExpensesSection => 'مصاريف الرصيد اليومي';

  @override
  String get reportDailyCashExpensesSection => 'مصاريف القاصة';

  @override
  String get reportDailyCashMovementsSection => 'حركات القاصة لهذا اليوم';

  @override
  String get reportDailyClosingCashbox => 'القاصة بنهاية اليوم';

  @override
  String get reportDailyColCategory => 'الخانة';

  @override
  String get reportDailyColAmount => 'المبلغ · د.ع';

  @override
  String get reportDailyColSource => 'مصدر الدفع';

  @override
  String get reportDailyColNotes => 'الملاحظات';

  @override
  String get reportDailyColTotal => 'المجموع';

  @override
  String get reportDailyColMovement => 'الحركة';

  @override
  String get reportDailyColDetails => 'التفاصيل';

  @override
  String reportInvoiceTitle(String number) {
    return 'قائمة $number';
  }

  @override
  String get reportInvoiceSupplier => 'المورد';

  @override
  String get reportInvoicePhone => 'الهاتف';

  @override
  String get reportInvoiceTotal => 'قيمة القائمة';

  @override
  String get reportInvoicePaid => 'المسدّد من القائمة';

  @override
  String get reportInvoiceDue => 'المتبقي من القائمة';

  @override
  String get reportInvoiceLinesSection => 'مواد القائمة';

  @override
  String get reportInvoiceColMaterial => 'المادة';

  @override
  String get reportInvoiceColUnit => 'الوحدة';

  @override
  String get reportInvoiceColQtyCartonPiece => 'الكمية · كارتون / قطعة';

  @override
  String get reportInvoiceColPriceCartonPiece => 'السعر · كارتون / قطعة';

  @override
  String get reportInvoiceColTotal => 'الإجمالي · د.ع';

  @override
  String get reportInvoicePaymentsSection => 'تسديدات هذه القائمة';

  @override
  String get reportInvoiceColDate => 'التاريخ';

  @override
  String get reportInvoiceColPaidAmount => 'المدفوع · د.ع';

  @override
  String get reportInvoiceColForInvoice => 'للقائمة';

  @override
  String get reportInvoiceColForDebt => 'للديون';

  @override
  String get reportInvoiceColSourceNotes => 'المصدر / الملاحظات';

  @override
  String get reportInvoiceNotes => 'ملاحظات القائمة';

  @override
  String get reportInvoiceBalanceBefore => 'الحساب قبل هذه القائمة';

  @override
  String get reportInvoiceDebtAtExport => 'الديون الباقية وقت التصدير';

  @override
  String get reportInvoiceTotalBalanceAtExport =>
      'إجمالي الحساب عليك وقت التصدير';

  @override
  String reportSaleTitle(String number) {
    return 'فاتورة بيع $number';
  }

  @override
  String get reportSaleOrderType => 'نوع الطلب';

  @override
  String get reportSaleStatus => 'الحالة';

  @override
  String get reportSaleStatusVoid => 'ملغاة';

  @override
  String get reportSaleStatusCompleted => 'مكتملة';

  @override
  String get reportSaleVoidReason => 'سبب الإلغاء';

  @override
  String get reportSaleNote => 'ملاحظة';

  @override
  String get reportSaleItemsSection => 'أصناف البيع';

  @override
  String get reportSaleColItem => 'الصنف';

  @override
  String get reportSaleColUnit => 'الوحدة';

  @override
  String get reportSaleColQty => 'الكمية';

  @override
  String get reportSaleColPrice => 'سعر البيع · د.ع';

  @override
  String get reportSaleColTotal => 'المجموع · د.ع';

  @override
  String get reportSaleSubtotal => 'المجموع قبل الخصم';

  @override
  String get reportSaleDiscount => 'الخصم';

  @override
  String get reportSaleTotal => 'إجمالي البيع';

  @override
  String get reportSaleCashReceived => 'النقد المستلم';

  @override
  String get reportSaleChange => 'الباقي للزبون';

  @override
  String get reportSaleReturnsSection => 'المرتجعات المسجلة';

  @override
  String get reportSaleColReturnDate => 'التاريخ';

  @override
  String get reportSaleColReturnReason => 'السبب';

  @override
  String get reportSaleColReturnAmount => 'المبلغ المرتجع · د.ع';

  @override
  String get reportSaleRemainingAfterReturns => 'المتبقي بعد المرتجعات';

  @override
  String get reportSalesSummaryTitle => 'ملخص المبيعات';

  @override
  String get reportSalesSearch => 'البحث';

  @override
  String get reportSalesAfterDiscount => 'المبيعات بعد الخصم';

  @override
  String get reportSalesPeriodReturns => 'مرتجعات الفترة';

  @override
  String get reportSalesNetCollectionNote => 'صافي التحصيل، ليس صافي الربح';

  @override
  String get reportSalesTableTitle => 'المبيعات';

  @override
  String get reportSalesColInvoice => 'الفاتورة';

  @override
  String get reportSalesColDateTime => 'التاريخ / الوقت';

  @override
  String get reportSalesColOrderType => 'نوع الطلب';

  @override
  String get reportSalesColStatus => 'الحالة';

  @override
  String get reportSalesColTotal => 'الإجمالي · د.ع';

  @override
  String get reportSalesReturnsTableTitle => 'مرتجعات الفترة';

  @override
  String get reportStatementTitle => 'كشف المصروفات';

  @override
  String get reportStatementSource => 'المصدر';

  @override
  String get reportStatementRowsTitle => 'المصروفات المدفوعة';

  @override
  String get reportStatementColDate => 'التاريخ';

  @override
  String get reportStatementColCategory => 'الخانة';

  @override
  String get reportStatementColAmount => 'المبلغ · د.ع';

  @override
  String get reportStatementColOrigin => 'المصدر الأصلي';

  @override
  String get reportStatementColDetails => 'التفاصيل';

  @override
  String get reportCashTitle => 'كشف القاصة';

  @override
  String get reportCashOpening => 'افتتاح الفترة';

  @override
  String get reportCashClosing => 'إغلاق الفترة';

  @override
  String get reportCashKindFilter => 'نوع الحركة';

  @override
  String get reportCashNote =>
      'الرصيد يشمل كل المصادر حتى لو كانت الحركات مصفاة.';

  @override
  String get reportCashTableTitle => 'حركات القاصة';

  @override
  String get reportCashColBalanceAfter => 'الرصيد بعدها';

  @override
  String get reportCashTransferFromDaily => 'تحويل من اليومي';

  @override
  String get reportPaymentTitle => 'وصل تسديد';

  @override
  String get reportPaymentReference => 'المرجع';

  @override
  String reportPaymentInvoiceRef(String number) {
    return 'قائمة $number';
  }

  @override
  String get reportPaymentDebtRef => 'تسديد ديون';

  @override
  String get reportPaymentAmountPaid => 'المبلغ المسدد';

  @override
  String get reportPaymentBalanceAfter => 'الرصيد بعد هذه الدفعة';

  @override
  String get reportPaymentFundingSource => 'مصدر الدفع';

  @override
  String get galleryTitle => 'المكونات وحالات التفاعل';

  @override
  String get gallerySubtitle => 'بيئة تطوير · بيانات توضيحية';

  @override
  String get galleryFieldsSection => 'الحقول وحالاتها';

  @override
  String get galleryAmountLabel => 'المبلغ · دينار عراقي';

  @override
  String get galleryFocusPreview => 'معاينة التركيز';

  @override
  String get galleryDateLabel => 'التاريخ';

  @override
  String get galleryQuantityLabel => 'الكمية';

  @override
  String get galleryInvalidLabel => 'قيمة غير صالحة';

  @override
  String get galleryInvalidValue => 'غير صالح';

  @override
  String get galleryInvalidError => 'يرجى مراجعة القيمة';

  @override
  String get gallerySelectLabel => 'النوع';

  @override
  String get gallerySelectChoice => 'اختيار';

  @override
  String get galleryDisabledButton => 'غير متاح';

  @override
  String get galleryStatusSection => 'الحفظ والتنبيهات';

  @override
  String get galleryStatusSaving => 'جارٍ الحفظ...';

  @override
  String get galleryStatusSaved => 'محفوظ على جهازك';

  @override
  String get galleryStatusError => 'تعذر الحفظ. أعد المحاولة.';

  @override
  String get galleryShowToast => 'إظهار تنبيه';

  @override
  String get galleryDisplayStatesSection => 'حالات العرض';

  @override
  String get galleryBadgeReady => 'جاهز';

  @override
  String get galleryStandardDialog => 'نافذة قياسية';

  @override
  String get gallerySampleBody => 'بيانات توضيحية';

  @override
  String get galleryTableDate => 'التاريخ';

  @override
  String get galleryTableDesc => 'البيان';

  @override
  String get galleryTableAmount => 'المبلغ · د.ع';

  @override
  String get galleryTableSampleDesc => 'بيان توضيحي';

  @override
  String get gallerySearch => 'البحث';

  @override
  String get galleryFrom => 'من';

  @override
  String get galleryTo => 'إلى';

  @override
  String get galleryPagination => 'صفحة 1 من 2 · 60 نتيجة';

  @override
  String get demoSalesStatusBadge => 'جاهز لاستقبال الطلبات';

  @override
  String get demoSalesHeldButton => 'الطلبات المعلقة · 1';

  @override
  String get demoSalesHeldToast => 'طلب توضيحي محفوظ في الجلسة';

  @override
  String get demoSalesRecoveredDraft =>
      'تمت استعادة فاتورتك غير المكتملة. راجع التاريخ والأسعار قبل تأكيد البيع.';

  @override
  String get demoSalesPhotoAttribution => 'الصور مرجعية توضيحية';

  @override
  String get demoSalesBadgeTwoItems => 'صنفان';

  @override
  String get demoSalesSubtotalLabel => 'المجموع';

  @override
  String get demoSalesTotalLabel => 'الإجمالي';

  @override
  String get demoSalesCurrencyLabel => 'دينار عراقي';

  @override
  String get demoSalesToastNotRecorded => 'مثال توضيحي فقط · لم يتم تسجيل بيع';

  @override
  String demoSalesSelectedToast(String name) {
    return 'تم اختيار $name · مثال توضيحي';
  }

  @override
  String get demoCatGrills => 'المشاوي';

  @override
  String get demoCatChicken => 'الدجاج';

  @override
  String get demoCatDulaimiya => 'الدليمية';

  @override
  String get demoCatSides => 'الإضافات';

  @override
  String get demoCatDrinks => 'المشروبات';

  @override
  String get demoStockBeef => 'بالمخزن 18 · بالطلب 2 قطعة';

  @override
  String get demoStockChicken => 'بالمخزن 18 · بالطلب 0 قطعة';

  @override
  String get demoStockGrill => 'بالمخزن 19 · بالطلب 0 قطعة';

  @override
  String get demoStockRiceChicken => 'بالمخزن 20 · بالطلب 0 قطعة';

  @override
  String get demoStockRice => 'بالمخزن 20 · بالطلب 1 قطعة';

  @override
  String get demoStockAppetizers => 'بالمخزن 20 · بالطلب 0 قطعة';

  @override
  String get demoStockWater => 'بالمخزن 2 · بالطلب 0 قطعة';

  @override
  String get demoStockCola => 'بالمخزن 20 · بالطلب 0 قطعة';

  @override
  String get demoInvoiceSubtitle => 'حساب مورد توضيحي';

  @override
  String get demoInvoiceToastNotSaved => 'مثال توضيحي فقط · لم يتم حفظ قائمة';

  @override
  String get demoInvoiceDefaultSupplier => 'مورد توضيحي';

  @override
  String get demoInvoiceMaterialHint => 'اختار أو اكتب اسم المادة';

  @override
  String get demoInvoicePiecePrice => 'سعر القطعة';

  @override
  String get demoInvoiceCartonCount => 'عدد الكارتونات';

  @override
  String get demoInvoiceCartonPrice => 'سعر الكارتون';

  @override
  String get demoInvoiceNoteHint => 'ملاحظة اختيارية للقائمة';

  @override
  String get demoInvoiceTotalLabel => 'مجموع القائمة · د.ع';

  @override
  String get demoInvoicePreviousBalance => 'الرصيد السابق · د.ع';

  @override
  String get probeTitle => 'اختبار تقني — بيانات تجريبية فقط';

  @override
  String get probeNote =>
      'بيئة تطوير معزولة. تستخدم هذه الأدوات ملفاً تجريبياً فقط. نجاح المشاركة أو الطباعة يعني تسليم الطلب للنظام ولا يثبت وصوله أو طباعته.';

  @override
  String get probeOpenFile => 'فتح ملف تجريبي';

  @override
  String get probeExportFile => 'تصدير الملف التجريبي';

  @override
  String get probeWriteReopen => 'حفظ وإعادة قراءة التجربة';

  @override
  String get probeReopenAfterRestart => 'قراءة المحفوظ بعد إعادة التشغيل';

  @override
  String get probeGeneratePdf => 'إنشاء PDF عربي دون إنترنت';

  @override
  String get probeSharePdf => 'فتح نافذة المشاركة';

  @override
  String get probePrintPdf => 'فتح نافذة الطباعة';

  @override
  String get probeStatusIdle => 'جاهز للاختبار';

  @override
  String get probeStatusRunning => 'جارٍ الاختبار…';

  @override
  String get probeStatusSuccess => 'اكتمل الاختبار';

  @override
  String get probeStatusCancelled => 'أُلغي الاختيار';

  @override
  String get probeStatusFailure => 'تعذّر الاختبار. يمكن إعادة المحاولة.';

  @override
  String get probeIsolatedSessionFailed => 'تعذر بدء جلسة الاختبار المعزولة';

  @override
  String get portableSelectedBackup => 'النسخة المحددة';

  @override
  String get portableNotSet => 'غير محدد';

  @override
  String get partiesReverifySave => 'إعادة التحقق من الحفظ';

  @override
  String get partiesUnsavedChangesBody => 'تغييراتك لم تُحفظ بعد.';

  @override
  String get partiesNotesLabel => 'ملاحظات';

  @override
  String get partiesPdfDelivered => 'تم تسليم PDF.';

  @override
  String get partiesExportCancelled => 'أُلغي التصدير؛ لم تتغير الحسابات.';

  @override
  String get partiesExportFailed =>
      'تعذّر التصدير. أعد المحاولة بالنسخة نفسها.';

  @override
  String get partiesExportUnavailable => 'تصدير هذا المستند غير متاح حالياً.';

  @override
  String get partiesPurchaseInvoicesTitle => 'قوائم المشتريات';

  @override
  String partiesAmountIqd(String amount) {
    return '$amount د.ع';
  }

  @override
  String partiesLedgerSignedAmount(String sign, String amount) {
    return '$sign $amount د.ع';
  }

  @override
  String get reportActionShare => 'مشاركة';

  @override
  String get reportActionPrint => 'طباعة';

  @override
  String get reportCashKindManual => 'حركة قاصة يدوية';

  @override
  String get reportCashKindExpense => 'مصروف';

  @override
  String get reportCashKindSupplierPayment => 'تسديد مورد';

  @override
  String get reportProbeHeading => 'اختبار تقني معزول — بيانات تجريبية فقط';

  @override
  String reportProbeSequence(int sequence) {
    return 'التسلسل: $sequence';
  }

  @override
  String accountingAmountIqd(String amount) {
    return '$amount د.ع';
  }

  @override
  String get dailyCashFromDateLabel => 'من تاريخ YYYY-MM-DD';

  @override
  String get dailyCashToDateLabel => 'إلى تاريخ YYYY-MM-DD';

  @override
  String dailyCashMovementTitle(String type, String amount) {
    return '$type · $amount';
  }

  @override
  String get dayDateReasonLabel => 'سبب تصحيح التاريخ';

  @override
  String get transferAvailableNotRecorded => 'غير مسجل';

  @override
  String get settingsAboutCurrencyLabel => 'العملة';

  @override
  String get settingsReconcileReopen =>
      'أعد فتح الإعدادات لقراءة الحالة المحفوظة.';

  @override
  String get settingsReconcileFailed =>
      'تعذّر التحقق. تبقى التعديلات محفوظة هنا.';

  @override
  String get settingsLanguageSessionOnly =>
      'تعذّر تأكيد اللغة المحفوظة؛ يُطبّق هذا الاختيار لهذه الجلسة فقط.';

  @override
  String get shellUndoLegacySuccess => 'تم التراجع مع حفظ السجل.';

  @override
  String get shellUndoLegacyFailed =>
      'تعذّر التراجع بأمان. بقيت السجلات والمدخلات.';

  @override
  String get shellUndoSessionSuccess => 'تم التراجع مع حفظ سجل التغيير.';

  @override
  String get shellUndoSessionFailed =>
      'تعذّر التراجع بأمان. بقي السجل؛ قد يحتاج التغيير إلى استعادة تصحيح مرتبطة أو إعادة تحقق.';

  @override
  String get shellUndoVerifyBeforeLeaving =>
      'أكمل التحقق من التراجع قبل مغادرة الصفحة.';

  @override
  String get uiDemoItemChickenDulaimiya => 'دليمية دجاج';

  @override
  String get uiDemoItemAppetizerPlate => 'صحن مقبلات';

  @override
  String get stockHistoryNoDataTitle => 'لا توجد بيانات';

  @override
  String get stockHistoryNoAccountsMessage => 'الحسابات غير متوفرة حالياً.';

  @override
  String get productErrOperationCancelled => 'تم إلغاء العملية.';

  @override
  String get productNoPhotoStacked => 'بدون\nصورة';

  @override
  String get productMinStockAlertLabel =>
      'تنبيه عند وصول الكمية إلى (الحد الأدنى)';

  @override
  String get stockMovementNotesOptional => 'ملاحظات (اختياري)';

  @override
  String salesAmountIqd(String amount) {
    return '$amount د.ع';
  }

  @override
  String salesHeldLineSummary(int count, String date) {
    return '$count أصناف · $date';
  }

  @override
  String salesInventoryLowStockAlert(int count) {
    return '$count أصناف تحتاج تزويد';
  }

  @override
  String salesHistoryCompletedCount(int count) {
    return '$count فواتير مكتملة';
  }

  @override
  String salesHistoryVoidCount(int count) {
    return '$count فواتير ملغاة';
  }

  @override
  String salesHistoryTotalWithState(String amount, String state) {
    return '$amount د.ع · $state';
  }

  @override
  String salesReturnLineDetail(String name, String quantity, String restock) {
    return '$name · $quantity · $restock';
  }

  @override
  String salesCategoryCount(String group, int count) {
    return '$group · $count';
  }

  @override
  String portableJournalEntryCount(int count) {
    return '$count قيد';
  }

  @override
  String portableReceiptCount(int count) {
    return '$count إيصال';
  }

  @override
  String portableByteCount(int count) {
    return '$count بايت';
  }
}
