import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Dakhl Restaurant'**
  String get appTitle;

  /// No description provided for @brandName.
  ///
  /// In en, this message translates to:
  /// **'Dakhl'**
  String get brandName;

  /// No description provided for @brandSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restaurant Accounts'**
  String get brandSubtitle;

  /// No description provided for @currencyCode.
  ///
  /// In en, this message translates to:
  /// **'IQD'**
  String get currencyCode;

  /// No description provided for @currencyFullName.
  ///
  /// In en, this message translates to:
  /// **'Iraqi Dinar · IQD'**
  String get currencyFullName;

  /// No description provided for @navSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get navSales;

  /// No description provided for @navSaleHistory.
  ///
  /// In en, this message translates to:
  /// **'Sales History'**
  String get navSaleHistory;

  /// No description provided for @navInventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get navInventory;

  /// No description provided for @navExpenses.
  ///
  /// In en, this message translates to:
  /// **'Daily Expenses'**
  String get navExpenses;

  /// No description provided for @navStatement.
  ///
  /// In en, this message translates to:
  /// **'Account Statement'**
  String get navStatement;

  /// No description provided for @navSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get navSuppliers;

  /// No description provided for @navInvoices.
  ///
  /// In en, this message translates to:
  /// **'Purchase Invoices'**
  String get navInvoices;

  /// No description provided for @navMaterials.
  ///
  /// In en, this message translates to:
  /// **'Materials & Prices'**
  String get navMaterials;

  /// No description provided for @navPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get navPayments;

  /// No description provided for @navCash.
  ///
  /// In en, this message translates to:
  /// **'Cashbox'**
  String get navCash;

  /// No description provided for @navCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get navCategories;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navSettingsDrawer.
  ///
  /// In en, this message translates to:
  /// **'Settings & Backups'**
  String get navSettingsDrawer;

  /// No description provided for @navGroupSalesInventory.
  ///
  /// In en, this message translates to:
  /// **'Sales & Inventory'**
  String get navGroupSalesInventory;

  /// No description provided for @navGroupPurchasing.
  ///
  /// In en, this message translates to:
  /// **'Purchasing & Suppliers'**
  String get navGroupPurchasing;

  /// No description provided for @navGroupAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get navGroupAccounts;

  /// No description provided for @navGroupManagement.
  ///
  /// In en, this message translates to:
  /// **'Management'**
  String get navGroupManagement;

  /// No description provided for @shellMainMenuTooltip.
  ///
  /// In en, this message translates to:
  /// **'Main menu'**
  String get shellMainMenuTooltip;

  /// No description provided for @shellCloseMenu.
  ///
  /// In en, this message translates to:
  /// **'Close menu'**
  String get shellCloseMenu;

  /// No description provided for @shellQuickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick access'**
  String get shellQuickAccess;

  /// No description provided for @shellCustomizeShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Customize shortcuts'**
  String get shellCustomizeShortcuts;

  /// No description provided for @shellUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get shellUndo;

  /// No description provided for @shellRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get shellRetry;

  /// No description provided for @shellLoadingPrefs.
  ///
  /// In en, this message translates to:
  /// **'Loading display settings...'**
  String get shellLoadingPrefs;

  /// No description provided for @shellReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load settings; navigation applies to this session only.'**
  String get shellReadFailed;

  /// No description provided for @shellSavingPrefs.
  ///
  /// In en, this message translates to:
  /// **'Saving display settings...'**
  String get shellSavingPrefs;

  /// No description provided for @shellConflictPrefs.
  ///
  /// In en, this message translates to:
  /// **'Saved settings changed; reload before saving.'**
  String get shellConflictPrefs;

  /// No description provided for @shellCommitUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm save; re-verify.'**
  String get shellCommitUnknown;

  /// No description provided for @shellSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Save failed. Your changes are kept; please retry.'**
  String get shellSaveFailed;

  /// No description provided for @shellSessionOnly.
  ///
  /// In en, this message translates to:
  /// **'Display changes are for this session only; not saved to device.'**
  String get shellSessionOnly;

  /// No description provided for @shellSavedOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device'**
  String get shellSavedOnDevice;

  /// No description provided for @shellPendingOperation.
  ///
  /// In en, this message translates to:
  /// **'An operation could not be confirmed; verify that operation first.'**
  String get shellPendingOperation;

  /// No description provided for @shellSavingOperation.
  ///
  /// In en, this message translates to:
  /// **'Saving operation...'**
  String get shellSavingOperation;

  /// No description provided for @shellDemoOnlyToast.
  ///
  /// In en, this message translates to:
  /// **'Preview only'**
  String get shellDemoOnlyToast;

  /// No description provided for @shortcutsDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Top Bar Shortcuts'**
  String get shortcutsDialogTitle;

  /// No description provided for @shortcutSlotLabel.
  ///
  /// In en, this message translates to:
  /// **'Shortcut {number}'**
  String shortcutSlotLabel(int number);

  /// No description provided for @shortcutNone.
  ///
  /// In en, this message translates to:
  /// **'No shortcut'**
  String get shortcutNone;

  /// No description provided for @shortcutsSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Shortcuts'**
  String get shortcutsSaveButton;

  /// No description provided for @shortcutsRereadSettings.
  ///
  /// In en, this message translates to:
  /// **'Reload Settings'**
  String get shortcutsRereadSettings;

  /// No description provided for @shortcutsConflictError.
  ///
  /// In en, this message translates to:
  /// **'Saved settings changed; reload and review your choices before saving.'**
  String get shortcutsConflictError;

  /// No description provided for @shortcutsSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save shortcuts. Your choices are preserved; try again.'**
  String get shortcutsSaveError;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get actionSaveChanges;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @actionReverify.
  ///
  /// In en, this message translates to:
  /// **'Re-verify'**
  String get actionReverify;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionConfirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get actionConfirmDelete;

  /// No description provided for @actionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// No description provided for @actionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get actionAdd;

  /// No description provided for @actionEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get actionEnable;

  /// No description provided for @actionDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get actionDisable;

  /// No description provided for @actionPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get actionPrevious;

  /// No description provided for @actionNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get actionNext;

  /// No description provided for @actionApplyFilter.
  ///
  /// In en, this message translates to:
  /// **'Apply Filter'**
  String get actionApplyFilter;

  /// No description provided for @actionClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear / All'**
  String get actionClearAll;

  /// No description provided for @actionResetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset Filters'**
  String get actionResetFilters;

  /// No description provided for @actionPickDate.
  ///
  /// In en, this message translates to:
  /// **'Choose date'**
  String get actionPickDate;

  /// No description provided for @actionOpenPdf.
  ///
  /// In en, this message translates to:
  /// **'Open PDF'**
  String get actionOpenPdf;

  /// No description provided for @actionSavePdf.
  ///
  /// In en, this message translates to:
  /// **'Save PDF'**
  String get actionSavePdf;

  /// No description provided for @actionSharePdf.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get actionSharePdf;

  /// No description provided for @actionPrintPdf.
  ///
  /// In en, this message translates to:
  /// **'Print PDF'**
  String get actionPrintPdf;

  /// No description provided for @actionExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get actionExportPdf;

  /// No description provided for @actionExportViewPdf.
  ///
  /// In en, this message translates to:
  /// **'Export This View as PDF'**
  String get actionExportViewPdf;

  /// No description provided for @commonAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get commonAll;

  /// No description provided for @commonUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Unnamed'**
  String get commonUnnamed;

  /// No description provided for @commonNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get commonNotRecorded;

  /// No description provided for @commonNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get commonNote;

  /// No description provided for @commonNotesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get commonNotesOptional;

  /// No description provided for @commonDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get commonDate;

  /// No description provided for @commonFromDate.
  ///
  /// In en, this message translates to:
  /// **'From date'**
  String get commonFromDate;

  /// No description provided for @commonToDate.
  ///
  /// In en, this message translates to:
  /// **'To date'**
  String get commonToDate;

  /// No description provided for @commonDateYmdHint.
  ///
  /// In en, this message translates to:
  /// **'YYYY-MM-DD'**
  String get commonDateYmdHint;

  /// No description provided for @commonAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get commonAmount;

  /// No description provided for @commonAmountIqd.
  ///
  /// In en, this message translates to:
  /// **'Amount · IQD'**
  String get commonAmountIqd;

  /// No description provided for @commonReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get commonReason;

  /// No description provided for @commonCorrectionReason.
  ///
  /// In en, this message translates to:
  /// **'Correction reason'**
  String get commonCorrectionReason;

  /// No description provided for @commonPiece.
  ///
  /// In en, this message translates to:
  /// **'Piece'**
  String get commonPiece;

  /// No description provided for @commonWorkingPrefix.
  ///
  /// In en, this message translates to:
  /// **'Working: {label}'**
  String commonWorkingPrefix(String label);

  /// No description provided for @commonSavingIndicator.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get commonSavingIndicator;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get commonLoading;

  /// No description provided for @commonEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show'**
  String get commonEmptyTitle;

  /// No description provided for @commonEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Records will appear here once added.'**
  String get commonEmptyMessage;

  /// No description provided for @commonCloseDialog.
  ///
  /// In en, this message translates to:
  /// **'Close dialog'**
  String get commonCloseDialog;

  /// No description provided for @commonDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get commonDiscardTitle;

  /// No description provided for @commonDiscardPrompt.
  ///
  /// In en, this message translates to:
  /// **'Discard your unsaved changes?'**
  String get commonDiscardPrompt;

  /// No description provided for @commonDiscardSubtext.
  ///
  /// In en, this message translates to:
  /// **'Staying keeps your current edits intact.'**
  String get commonDiscardSubtext;

  /// No description provided for @commonKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep Editing'**
  String get commonKeepEditing;

  /// No description provided for @commonDiscardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard Changes'**
  String get commonDiscardChanges;

  /// No description provided for @commonPaginationLabel.
  ///
  /// In en, this message translates to:
  /// **'Results pagination'**
  String get commonPaginationLabel;

  /// No description provided for @commonPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {count}'**
  String commonPageOf(int page, int count);

  /// No description provided for @commonPreviousPage.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get commonPreviousPage;

  /// No description provided for @commonNextPage.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get commonNextPage;

  /// No description provided for @commonDecrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease {label}'**
  String commonDecrease(String label);

  /// No description provided for @commonIncrease.
  ///
  /// In en, this message translates to:
  /// **'Increase {label}'**
  String commonIncrease(String label);

  /// No description provided for @languageSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get languageSectionTitle;

  /// No description provided for @languageSectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Switch the interface, typography, layout direction, and reports between English and Arabic. Changes apply immediately on this device.'**
  String get languageSectionSubtitle;

  /// No description provided for @languageFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Display language'**
  String get languageFieldLabel;

  /// No description provided for @languageEnglishOption.
  ///
  /// In en, this message translates to:
  /// **'English (Left-to-Right)'**
  String get languageEnglishOption;

  /// No description provided for @languageArabicOption.
  ///
  /// In en, this message translates to:
  /// **'العربية · Arabic (Right-to-Left)'**
  String get languageArabicOption;

  /// No description provided for @languageCurrentSummaryEn.
  ///
  /// In en, this message translates to:
  /// **'English · Left-to-Right (LTR)'**
  String get languageCurrentSummaryEn;

  /// No description provided for @languageCurrentSummaryAr.
  ///
  /// In en, this message translates to:
  /// **'Arabic · Right-to-Left (RTL)'**
  String get languageCurrentSummaryAr;

  /// No description provided for @languageReadoutLabel.
  ///
  /// In en, this message translates to:
  /// **'Language & Direction'**
  String get languageReadoutLabel;

  /// No description provided for @settingsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings & Backups'**
  String get settingsPageTitle;

  /// No description provided for @settingsPageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure Dakhl to fit your restaurant workflow.'**
  String get settingsPageSubtitle;

  /// No description provided for @settingsTabRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant & Receipt'**
  String get settingsTabRestaurant;

  /// No description provided for @settingsTabWorkflow.
  ///
  /// In en, this message translates to:
  /// **'Sales & Shortcuts'**
  String get settingsTabWorkflow;

  /// No description provided for @settingsTabBackups.
  ///
  /// In en, this message translates to:
  /// **'Backups & Data'**
  String get settingsTabBackups;

  /// No description provided for @settingsTabAbout.
  ///
  /// In en, this message translates to:
  /// **'About Dakhl'**
  String get settingsTabAbout;

  /// No description provided for @settingsUnsavedStatus.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes'**
  String get settingsUnsavedStatus;

  /// No description provided for @settingsSavedStatus.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get settingsSavedStatus;

  /// No description provided for @settingsDiscardEdits.
  ///
  /// In en, this message translates to:
  /// **'Discard Edits'**
  String get settingsDiscardEdits;

  /// No description provided for @settingsSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Settings saved.'**
  String get settingsSavedSuccess;

  /// No description provided for @settingsSaveUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm save. Re-verify before trying again.'**
  String get settingsSaveUnknown;

  /// No description provided for @settingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save settings. Review values or reopen settings if accounts changed.'**
  String get settingsSaveFailed;

  /// No description provided for @settingsAddPendingTypeFirst.
  ///
  /// In en, this message translates to:
  /// **'Add or clear the typed order type before saving.'**
  String get settingsAddPendingTypeFirst;

  /// No description provided for @settingsInvalidOrderType.
  ///
  /// In en, this message translates to:
  /// **'Enter a unique order type, keeping at least 1 active and at most 20 total.'**
  String get settingsInvalidOrderType;

  /// No description provided for @settingsReceiptHeading.
  ///
  /// In en, this message translates to:
  /// **'Your Restaurant Name on Every Receipt'**
  String get settingsReceiptHeading;

  /// No description provided for @settingsReceiptSubheading.
  ///
  /// In en, this message translates to:
  /// **'Edit receipt details and preview how they will print before saving.'**
  String get settingsReceiptSubheading;

  /// No description provided for @settingsReceiptFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Restaurant Receipt Identity'**
  String get settingsReceiptFormTitle;

  /// No description provided for @settingsRestaurantNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Restaurant name on receipt'**
  String get settingsRestaurantNameLabel;

  /// No description provided for @settingsContactLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone or address · optional'**
  String get settingsContactLabel;

  /// No description provided for @settingsFooterLabel.
  ///
  /// In en, this message translates to:
  /// **'Receipt footer message · optional'**
  String get settingsFooterLabel;

  /// No description provided for @settingsLivePreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Live preview · Dakhl / Cash Sale Receipt'**
  String get settingsLivePreviewTitle;

  /// No description provided for @settingsYourRestaurantPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your Restaurant Name'**
  String get settingsYourRestaurantPlaceholder;

  /// No description provided for @settingsPreviewColumns.
  ///
  /// In en, this message translates to:
  /// **'Item                          Qty · Amount'**
  String get settingsPreviewColumns;

  /// No description provided for @settingsPreviewSampleBody.
  ///
  /// In en, this message translates to:
  /// **'Order items will appear here during checkout'**
  String get settingsPreviewSampleBody;

  /// No description provided for @settingsPreviewNote.
  ///
  /// In en, this message translates to:
  /// **'Changes apply to future receipts.'**
  String get settingsPreviewNote;

  /// No description provided for @settingsWorkflowHeading.
  ///
  /// In en, this message translates to:
  /// **'Faster Access, Clearer Checkout'**
  String get settingsWorkflowHeading;

  /// No description provided for @settingsWorkflowSubheading.
  ///
  /// In en, this message translates to:
  /// **'Choose your favorite shortcut pages and order types.'**
  String get settingsWorkflowSubheading;

  /// No description provided for @settingsTopBarShortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Top Bar Shortcuts'**
  String get settingsTopBarShortcutsTitle;

  /// No description provided for @settingsTopBarShortcutsHint.
  ///
  /// In en, this message translates to:
  /// **'Order shown here matches the quick-access bar.'**
  String get settingsTopBarShortcutsHint;

  /// No description provided for @settingsMoveShortcutEarlier.
  ///
  /// In en, this message translates to:
  /// **'Move earlier'**
  String get settingsMoveShortcutEarlier;

  /// No description provided for @settingsOrderTypesTitle.
  ///
  /// In en, this message translates to:
  /// **'Order Types'**
  String get settingsOrderTypesTitle;

  /// No description provided for @settingsOrderTypesHint.
  ///
  /// In en, this message translates to:
  /// **'Manage your service types and default checkout type. Past saved receipts keep their original names.'**
  String get settingsOrderTypesHint;

  /// No description provided for @settingsDefaultOrderTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Default order type'**
  String get settingsDefaultOrderTypeLabel;

  /// No description provided for @settingsRenameOrderTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Order Type'**
  String get settingsRenameOrderTypeTitle;

  /// No description provided for @settingsOrderTypeNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Order type name'**
  String get settingsOrderTypeNameLabel;

  /// No description provided for @settingsNewOrderTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'New order type'**
  String get settingsNewOrderTypeLabel;

  /// No description provided for @settingsMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get settingsMoveUp;

  /// No description provided for @settingsMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get settingsMoveDown;

  /// No description provided for @settingsManageListsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage App Lists'**
  String get settingsManageListsTitle;

  /// No description provided for @settingsListCategories.
  ///
  /// In en, this message translates to:
  /// **'Expense Categories'**
  String get settingsListCategories;

  /// No description provided for @settingsListMaterials.
  ///
  /// In en, this message translates to:
  /// **'Materials & Prices'**
  String get settingsListMaterials;

  /// No description provided for @settingsListInventory.
  ///
  /// In en, this message translates to:
  /// **'Menu & Inventory'**
  String get settingsListInventory;

  /// No description provided for @settingsAboutHeading.
  ///
  /// In en, this message translates to:
  /// **'Dakhl, for Your Restaurant Accounts'**
  String get settingsAboutHeading;

  /// No description provided for @settingsAboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A private, offline workspace for your daily restaurant operations.'**
  String get settingsAboutSubtitle;

  /// No description provided for @settingsAboutAppVersion.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get settingsAboutAppVersion;

  /// No description provided for @settingsAboutStorageLabel.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get settingsAboutStorageLabel;

  /// No description provided for @settingsAboutStorageValue.
  ///
  /// In en, this message translates to:
  /// **'Local on this device'**
  String get settingsAboutStorageValue;

  /// No description provided for @settingsAccountingNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Accounting Rules'**
  String get settingsAccountingNotesTitle;

  /// No description provided for @settingsAccountingNote1.
  ///
  /// In en, this message translates to:
  /// **'The daily register and cashbox are separate. The cashbox share is deducted once.'**
  String get settingsAccountingNote1;

  /// No description provided for @settingsAccountingNote2.
  ///
  /// In en, this message translates to:
  /// **'Remaining cash is not net profit. This tracks actual cash balances, not an income statement.'**
  String get settingsAccountingNote2;

  /// No description provided for @settingsAccountingNote3.
  ///
  /// In en, this message translates to:
  /// **'Supplier invoices record debt; supplier payments enter daily expenses and deduct from their funding source once.'**
  String get settingsAccountingNote3;

  /// No description provided for @settingsUndoLastChangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Undo last change'**
  String get settingsUndoLastChangeLabel;

  /// No description provided for @settingsUndoLastChangeButton.
  ///
  /// In en, this message translates to:
  /// **'Undo Last Change'**
  String get settingsUndoLastChangeButton;

  /// No description provided for @orderTypeDineIn.
  ///
  /// In en, this message translates to:
  /// **'Dine-in'**
  String get orderTypeDineIn;

  /// No description provided for @orderTypeTakeaway.
  ///
  /// In en, this message translates to:
  /// **'Takeaway'**
  String get orderTypeTakeaway;

  /// No description provided for @orderTypeDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get orderTypeDelivery;

  /// No description provided for @builtinCategorySamoon.
  ///
  /// In en, this message translates to:
  /// **'Samoon'**
  String get builtinCategorySamoon;

  /// No description provided for @builtinCategoryBread.
  ///
  /// In en, this message translates to:
  /// **'Bread'**
  String get builtinCategoryBread;

  /// No description provided for @builtinCategoryFalafel.
  ///
  /// In en, this message translates to:
  /// **'Falafel'**
  String get builtinCategoryFalafel;

  /// No description provided for @builtinCategoryMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get builtinCategoryMarket;

  /// No description provided for @builtinCategoryFallback.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get builtinCategoryFallback;

  /// No description provided for @statusAccountsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading accounts...'**
  String get statusAccountsLoading;

  /// No description provided for @statusAccountsAbsent.
  ///
  /// In en, this message translates to:
  /// **'No saved accounts yet'**
  String get statusAccountsAbsent;

  /// No description provided for @statusAccountsSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get statusAccountsSaving;

  /// No description provided for @statusAccountsSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device'**
  String get statusAccountsSaved;

  /// No description provided for @statusAccountsProtected.
  ///
  /// In en, this message translates to:
  /// **'Could not open accounts'**
  String get statusAccountsProtected;

  /// No description provided for @statusAccountsCommitUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm save; re-verify.'**
  String get statusAccountsCommitUnknown;

  /// No description provided for @statusAccountsConflict.
  ///
  /// In en, this message translates to:
  /// **'Saved accounts changed; reload before continuing.'**
  String get statusAccountsConflict;

  /// No description provided for @statusAccountsImportReady.
  ///
  /// In en, this message translates to:
  /// **'Selected backup is ready to replace current accounts'**
  String get statusAccountsImportReady;

  /// No description provided for @statusAccountsRecoveryReady.
  ///
  /// In en, this message translates to:
  /// **'Previous local copy is ready to restore'**
  String get statusAccountsRecoveryReady;

  /// No description provided for @statusAccountsUnsupportedVersion.
  ///
  /// In en, this message translates to:
  /// **'Unsupported file version'**
  String get statusAccountsUnsupportedVersion;

  /// No description provided for @statusAccountsInvalidPayload.
  ///
  /// In en, this message translates to:
  /// **'Invalid backup file'**
  String get statusAccountsInvalidPayload;

  /// No description provided for @statusAccountsTooLarge.
  ///
  /// In en, this message translates to:
  /// **'File exceeds maximum allowed size'**
  String get statusAccountsTooLarge;

  /// No description provided for @statusAccountsNoPrevious.
  ///
  /// In en, this message translates to:
  /// **'No previous local copy available'**
  String get statusAccountsNoPrevious;

  /// No description provided for @statusAccountsFileError.
  ///
  /// In en, this message translates to:
  /// **'Could not open file'**
  String get statusAccountsFileError;

  /// No description provided for @statusAccountsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save'**
  String get statusAccountsSaveFailed;

  /// No description provided for @accountsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings & Backups'**
  String get accountsPageTitle;

  /// No description provided for @accountsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Data & Backups'**
  String get accountsSectionTitle;

  /// No description provided for @accountsFailedHint.
  ///
  /// In en, this message translates to:
  /// **'Your edits are still displayed. Please retry.'**
  String get accountsFailedHint;

  /// No description provided for @accountsProtectedHint.
  ///
  /// In en, this message translates to:
  /// **'Current accounts remain untouched. You can retry or inspect the previous local copy.'**
  String get accountsProtectedHint;

  /// No description provided for @accountsSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Accounts'**
  String get accountsSaveButton;

  /// No description provided for @accountsImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import Accounts'**
  String get accountsImportButton;

  /// No description provided for @accountsExportButton.
  ///
  /// In en, this message translates to:
  /// **'Export Accounts'**
  String get accountsExportButton;

  /// No description provided for @accountsRestorePreviousButton.
  ///
  /// In en, this message translates to:
  /// **'Restore Previous Copy'**
  String get accountsRestorePreviousButton;

  /// No description provided for @accountsReplaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace current accounts?'**
  String get accountsReplaceTitle;

  /// No description provided for @accountsRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore previous local copy?'**
  String get accountsRestoreTitle;

  /// No description provided for @accountsReplaceBody.
  ///
  /// In en, this message translates to:
  /// **'Current accounts will be replaced by the selected file. Your existing files are backed up first.'**
  String get accountsReplaceBody;

  /// No description provided for @accountsRestoreBody.
  ///
  /// In en, this message translates to:
  /// **'Current accounts will be replaced by the previous local copy. Your existing files remain preserved.'**
  String get accountsRestoreBody;

  /// No description provided for @accountsReplaceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Replace Accounts'**
  String get accountsReplaceConfirm;

  /// No description provided for @accountsChooseAnotherFile.
  ///
  /// In en, this message translates to:
  /// **'Choose Another File'**
  String get accountsChooseAnotherFile;

  /// No description provided for @accountsCheckFilePrompt.
  ///
  /// In en, this message translates to:
  /// **'Check the file and choose another backup. Current accounts were not changed.'**
  String get accountsCheckFilePrompt;

  /// No description provided for @accountsOpenFirstPrompt.
  ///
  /// In en, this message translates to:
  /// **'Open or create an account in Settings first.'**
  String get accountsOpenFirstPrompt;

  /// No description provided for @accountsPortableUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Complete account file service is unavailable.'**
  String get accountsPortableUnavailable;

  /// No description provided for @portableErrUnsupportedVersion.
  ///
  /// In en, this message translates to:
  /// **'Unsupported file version (requires version 12).'**
  String get portableErrUnsupportedVersion;

  /// No description provided for @portableErrInvalidPayload.
  ///
  /// In en, this message translates to:
  /// **'This file is not valid for import.'**
  String get portableErrInvalidPayload;

  /// No description provided for @portableErrTooLarge.
  ///
  /// In en, this message translates to:
  /// **'File is too large (20 MiB maximum).'**
  String get portableErrTooLarge;

  /// No description provided for @portableErrConflict.
  ///
  /// In en, this message translates to:
  /// **'Saved accounts changed; reload before continuing.'**
  String get portableErrConflict;

  /// No description provided for @portableErrCommitUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm save; re-verify.'**
  String get portableErrCommitUnknown;

  /// No description provided for @portableErrNoPrevious.
  ///
  /// In en, this message translates to:
  /// **'No previous backup copy is available to restore.'**
  String get portableErrNoPrevious;

  /// No description provided for @portableErrNoPending.
  ///
  /// In en, this message translates to:
  /// **'No backup is staged for import.'**
  String get portableErrNoPending;

  /// No description provided for @portableErrFileUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Could not open or read the file.'**
  String get portableErrFileUnreadable;

  /// No description provided for @portableErrCancelled.
  ///
  /// In en, this message translates to:
  /// **'File selection was cancelled.'**
  String get portableErrCancelled;

  /// No description provided for @portableErrBusy.
  ///
  /// In en, this message translates to:
  /// **'Another operation is currently in progress.'**
  String get portableErrBusy;

  /// No description provided for @portableErrDisposed.
  ///
  /// In en, this message translates to:
  /// **'Transfer view was closed.'**
  String get portableErrDisposed;

  /// No description provided for @portableErrCorrupt.
  ///
  /// In en, this message translates to:
  /// **'The file contents are invalid or damaged.'**
  String get portableErrCorrupt;

  /// No description provided for @portableErrUnsavedImport.
  ///
  /// In en, this message translates to:
  /// **'An imported backup is pending; cancel it first.'**
  String get portableErrUnsavedImport;

  /// No description provided for @portableErrMissing.
  ///
  /// In en, this message translates to:
  /// **'Account document was not found in storage.'**
  String get portableErrMissing;

  /// No description provided for @portableErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Could not complete operation ({code}).'**
  String portableErrGeneric(String code);

  /// No description provided for @portableBackupExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup exported successfully.'**
  String get portableBackupExportSuccess;

  /// No description provided for @portableBackupExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not export accounts: {detail}'**
  String portableBackupExportFailed(String detail);

  /// No description provided for @portableBackupImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not import file: {detail}'**
  String portableBackupImportFailed(String detail);

  /// No description provided for @portableImportReady.
  ///
  /// In en, this message translates to:
  /// **'Selected backup is ready to review and confirm replacement.'**
  String get portableImportReady;

  /// No description provided for @portablePreviousReady.
  ///
  /// In en, this message translates to:
  /// **'Previous copy is ready to review. Confirm restoration after inspecting details.'**
  String get portablePreviousReady;

  /// No description provided for @portableImportCancelled.
  ///
  /// In en, this message translates to:
  /// **'Import cancelled; current accounts kept.'**
  String get portableImportCancelled;

  /// No description provided for @portableConfirmImportBody.
  ///
  /// In en, this message translates to:
  /// **'Accounts will be replaced with \"{name}\". A copy of your current data is saved automatically in backup history before replacement.'**
  String portableConfirmImportBody(String name);

  /// No description provided for @portableImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Accounts replaced and previous copy preserved.'**
  String get portableImportSuccess;

  /// No description provided for @portableImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not replace accounts: {detail}'**
  String portableImportFailed(String detail);

  /// No description provided for @portableReconcileSuccess.
  ///
  /// In en, this message translates to:
  /// **'Save confirmed and imported backup activated.'**
  String get portableReconcileSuccess;

  /// No description provided for @portableReconcileFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not re-verify: {detail}'**
  String portableReconcileFailed(String detail);

  /// No description provided for @portableReloadSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account state refreshed from storage.'**
  String get portableReloadSuccess;

  /// No description provided for @portableReloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh state: {detail}'**
  String portableReloadFailed(String detail);

  /// No description provided for @portableBusySaving.
  ///
  /// In en, this message translates to:
  /// **'Running operation and saving data...'**
  String get portableBusySaving;

  /// No description provided for @portableUnknownBanner.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm save; re-verify the backup state.'**
  String get portableUnknownBanner;

  /// No description provided for @portableReloadBanner.
  ///
  /// In en, this message translates to:
  /// **'Saved accounts changed in storage; reload before continuing.'**
  String get portableReloadBanner;

  /// No description provided for @portablePreviousSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Previous Backup Summary'**
  String get portablePreviousSummaryTitle;

  /// No description provided for @portableImportSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Selected Import Summary'**
  String get portableImportSummaryTitle;

  /// No description provided for @portableCandidateBadge.
  ///
  /// In en, this message translates to:
  /// **'Staged for Replacement'**
  String get portableCandidateBadge;

  /// No description provided for @portableCandidateDescription.
  ///
  /// In en, this message translates to:
  /// **'Accounts will be replaced with the records below once confirmed. The original file is preserved untouched first.'**
  String get portableCandidateDescription;

  /// No description provided for @portableInfoRestaurantName.
  ///
  /// In en, this message translates to:
  /// **'Restaurant name in backup'**
  String get portableInfoRestaurantName;

  /// No description provided for @portableInfoJournalsCount.
  ///
  /// In en, this message translates to:
  /// **'Daily journal entries'**
  String get portableInfoJournalsCount;

  /// No description provided for @portableInfoReceiptsCount.
  ///
  /// In en, this message translates to:
  /// **'Verified receipts'**
  String get portableInfoReceiptsCount;

  /// No description provided for @portableInfoCutoverDate.
  ///
  /// In en, this message translates to:
  /// **'Financial ledger start date'**
  String get portableInfoCutoverDate;

  /// No description provided for @portableInfoFileSize.
  ///
  /// In en, this message translates to:
  /// **'File size'**
  String get portableInfoFileSize;

  /// No description provided for @portableBytes.
  ///
  /// In en, this message translates to:
  /// **'{count} bytes'**
  String portableBytes(int count);

  /// No description provided for @portableSchemaVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Format version'**
  String get portableSchemaVersionLabel;

  /// No description provided for @portableCoverageDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get portableCoverageDays;

  /// No description provided for @portableCoverageCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get portableCoverageCategories;

  /// No description provided for @portableCoverageProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get portableCoverageProducts;

  /// No description provided for @portableCoverageStockEntries.
  ///
  /// In en, this message translates to:
  /// **'Stock entries'**
  String get portableCoverageStockEntries;

  /// No description provided for @portableCoverageSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get portableCoverageSales;

  /// No description provided for @portableCoverageReturns.
  ///
  /// In en, this message translates to:
  /// **'Returns'**
  String get portableCoverageReturns;

  /// No description provided for @portableCoverageSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get portableCoverageSuppliers;

  /// No description provided for @portableCoverageMaterials.
  ///
  /// In en, this message translates to:
  /// **'Materials'**
  String get portableCoverageMaterials;

  /// No description provided for @portableCoverageInvoices.
  ///
  /// In en, this message translates to:
  /// **'Purchase invoices'**
  String get portableCoverageInvoices;

  /// No description provided for @portableCoveragePayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get portableCoveragePayments;

  /// No description provided for @portableCoverageDebts.
  ///
  /// In en, this message translates to:
  /// **'Additional debts'**
  String get portableCoverageDebts;

  /// No description provided for @portableCoverageTransactions.
  ///
  /// In en, this message translates to:
  /// **'Cashbox transactions'**
  String get portableCoverageTransactions;

  /// No description provided for @portableCoverageTransfers.
  ///
  /// In en, this message translates to:
  /// **'Daily-to-cashbox transfers'**
  String get portableCoverageTransfers;

  /// No description provided for @portableCoverageWorkers.
  ///
  /// In en, this message translates to:
  /// **'Legacy worker records'**
  String get portableCoverageWorkers;

  /// No description provided for @portableCoverageSavings.
  ///
  /// In en, this message translates to:
  /// **'Legacy advance entries'**
  String get portableCoverageSavings;

  /// No description provided for @portableHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Extra Backups, Peace of Mind'**
  String get portableHeaderTitle;

  /// No description provided for @portableHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Accounts save automatically on this device. Keep an extra copy somewhere independent.'**
  String get portableHeaderSubtitle;

  /// No description provided for @portableBackupStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup Status'**
  String get portableBackupStatusTitle;

  /// No description provided for @portableBackupStatusDesc.
  ///
  /// In en, this message translates to:
  /// **'Full account snapshot stored on this device.'**
  String get portableBackupStatusDesc;

  /// No description provided for @portableCurrentRestaurantLabel.
  ///
  /// In en, this message translates to:
  /// **'Current restaurant name'**
  String get portableCurrentRestaurantLabel;

  /// No description provided for @portableJournalsLabel.
  ///
  /// In en, this message translates to:
  /// **'Journal records'**
  String get portableJournalsLabel;

  /// No description provided for @portableJournalsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} entries'**
  String portableJournalsCount(int count);

  /// No description provided for @portableReceiptsLabel.
  ///
  /// In en, this message translates to:
  /// **'Verified receipts'**
  String get portableReceiptsLabel;

  /// No description provided for @portableReceiptsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} receipts'**
  String portableReceiptsCount(int count);

  /// No description provided for @portablePreviewPreviousButton.
  ///
  /// In en, this message translates to:
  /// **'Preview Previous Copy'**
  String get portablePreviewPreviousButton;

  /// No description provided for @portableRefreshButton.
  ///
  /// In en, this message translates to:
  /// **'Refresh Status'**
  String get portableRefreshButton;

  /// No description provided for @portableExportSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Backup'**
  String get portableExportSectionTitle;

  /// No description provided for @portableExportSectionDesc.
  ///
  /// In en, this message translates to:
  /// **'All accounts, sales, inventory, and settings in one version-12 file.'**
  String get portableExportSectionDesc;

  /// No description provided for @portableExportButton.
  ///
  /// In en, this message translates to:
  /// **'Export Backup'**
  String get portableExportButton;

  /// No description provided for @portableExportRetryButton.
  ///
  /// In en, this message translates to:
  /// **'Retry Export'**
  String get portableExportRetryButton;

  /// No description provided for @portableImportSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Saved Backup'**
  String get portableImportSectionTitle;

  /// No description provided for @portableImportSectionDesc.
  ///
  /// In en, this message translates to:
  /// **'Replaces current accounts after preview and confirmation. Current data is backed up before replacement.'**
  String get portableImportSectionDesc;

  /// No description provided for @portableImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import Backup'**
  String get portableImportButton;

  /// No description provided for @portableReopenFailureTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not resume operations session'**
  String get portableReopenFailureTitle;

  /// No description provided for @portableReopenFailureBody.
  ///
  /// In en, this message translates to:
  /// **'Could not open the operations session after import ({error}). Your saved account is safe in storage and can be reopened.'**
  String portableReopenFailureBody(String error);

  /// No description provided for @portableReopenButton.
  ///
  /// In en, this message translates to:
  /// **'Reopen Session'**
  String get portableReopenButton;

  /// No description provided for @salesBreadcrumb.
  ///
  /// In en, this message translates to:
  /// **'Sales / New Ticket'**
  String get salesBreadcrumb;

  /// No description provided for @salesTitle.
  ///
  /// In en, this message translates to:
  /// **'New Sale'**
  String get salesTitle;

  /// No description provided for @salesHeldButton.
  ///
  /// In en, this message translates to:
  /// **'Held Orders · {count}'**
  String salesHeldButton(int count);

  /// No description provided for @salesShortcutsHelpButton.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get salesShortcutsHelpButton;

  /// No description provided for @salesShortcutsHelpBody.
  ///
  /// In en, this message translates to:
  /// **'Cmd/Ctrl + K focuses product search. Cmd/Ctrl + Enter confirms cash checkout. Unsaved inputs are kept if saving fails.'**
  String get salesShortcutsHelpBody;

  /// No description provided for @salesCompactMode.
  ///
  /// In en, this message translates to:
  /// **'Compact View'**
  String get salesCompactMode;

  /// No description provided for @salesPhotoMode.
  ///
  /// In en, this message translates to:
  /// **'Photo View'**
  String get salesPhotoMode;

  /// No description provided for @salesReloadOrder.
  ///
  /// In en, this message translates to:
  /// **'Reload Saved Order'**
  String get salesReloadOrder;

  /// No description provided for @salesSavingOrder.
  ///
  /// In en, this message translates to:
  /// **'Saving order'**
  String get salesSavingOrder;

  /// No description provided for @salesAllItems.
  ///
  /// In en, this message translates to:
  /// **'All Items'**
  String get salesAllItems;

  /// No description provided for @salesSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search by item name or code...'**
  String get salesSearchLabel;

  /// No description provided for @salesNoItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get salesNoItemsTitle;

  /// No description provided for @salesNoItemsMessage.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or category.'**
  String get salesNoItemsMessage;

  /// No description provided for @salesNoTicketTitle.
  ///
  /// In en, this message translates to:
  /// **'No open ticket'**
  String get salesNoTicketTitle;

  /// No description provided for @salesNoTicketMessage.
  ///
  /// In en, this message translates to:
  /// **'Open or create accounts in Settings to start selling.'**
  String get salesNoTicketMessage;

  /// No description provided for @salesInStockAndOrder.
  ///
  /// In en, this message translates to:
  /// **'Stock {stock} · In order {inCart} {unit}'**
  String salesInStockAndOrder(String stock, String inCart, String unit);

  /// No description provided for @salesInOrder.
  ///
  /// In en, this message translates to:
  /// **'In order {inCart} {unit}'**
  String salesInOrder(String inCart, String unit);

  /// No description provided for @salesAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add {name}'**
  String salesAddItem(String name);

  /// No description provided for @salesOrderDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get salesOrderDetailsTitle;

  /// No description provided for @salesSelectItemPrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap an item to add it to the order.'**
  String get salesSelectItemPrompt;

  /// No description provided for @salesItemQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity for {item}'**
  String salesItemQuantityLabel(String item);

  /// No description provided for @salesRemoveItemTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get salesRemoveItemTooltip;

  /// No description provided for @salesPricePerUnit.
  ///
  /// In en, this message translates to:
  /// **'{price} IQD / unit'**
  String salesPricePerUnit(String price);

  /// No description provided for @salesSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal: {amount} IQD'**
  String salesSubtotal(String amount);

  /// No description provided for @salesOrderType.
  ///
  /// In en, this message translates to:
  /// **'Order type'**
  String get salesOrderType;

  /// No description provided for @salesSaleDate.
  ///
  /// In en, this message translates to:
  /// **'Sale date'**
  String get salesSaleDate;

  /// No description provided for @salesDiscountIqd.
  ///
  /// In en, this message translates to:
  /// **'Discount · IQD'**
  String get salesDiscountIqd;

  /// No description provided for @salesCheckoutGatedNote.
  ///
  /// In en, this message translates to:
  /// **'Checkout is unavailable until financial posting is active.'**
  String get salesCheckoutGatedNote;

  /// No description provided for @salesReverifySale.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Sale'**
  String get salesReverifySale;

  /// No description provided for @salesConfirmCashSale.
  ///
  /// In en, this message translates to:
  /// **'Confirm Cash Sale'**
  String get salesConfirmCashSale;

  /// No description provided for @salesHoldOrder.
  ///
  /// In en, this message translates to:
  /// **'Hold Order'**
  String get salesHoldOrder;

  /// No description provided for @salesClearTicket.
  ///
  /// In en, this message translates to:
  /// **'Clear Order'**
  String get salesClearTicket;

  /// No description provided for @salesClearConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear current order?'**
  String get salesClearConfirmTitle;

  /// No description provided for @salesClearConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Unsaved items will be removed; held orders and saved sales remain untouched.'**
  String get salesClearConfirmBody;

  /// No description provided for @salesClearNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Order clear was not confirmed; your items are kept.'**
  String get salesClearNotConfirmed;

  /// No description provided for @salesSaveFailedKeepInput.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm save. Your edits are kept; retry.'**
  String get salesSaveFailedKeepInput;

  /// No description provided for @salesCheckoutFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm sale; verify state before retrying.'**
  String get salesCheckoutFailed;

  /// No description provided for @salesSwapDefaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Held order'**
  String get salesSwapDefaultLabel;

  /// No description provided for @salesErrArchivedProduct.
  ///
  /// In en, this message translates to:
  /// **'Remove the disabled item from the order to continue.'**
  String get salesErrArchivedProduct;

  /// No description provided for @salesErrInsufficientStock.
  ///
  /// In en, this message translates to:
  /// **'Order quantity exceeds available stock on the sale date; adjust quantity.'**
  String get salesErrInsufficientStock;

  /// No description provided for @salesErrHeldLimit.
  ///
  /// In en, this message translates to:
  /// **'Maximum of 40 held orders reached.'**
  String get salesErrHeldLimit;

  /// No description provided for @salesErrInvalidOrderType.
  ///
  /// In en, this message translates to:
  /// **'Select an active order type before checkout.'**
  String get salesErrInvalidOrderType;

  /// No description provided for @salesErrFinalizedTicket.
  ///
  /// In en, this message translates to:
  /// **'This sale is already finalized; open it from Sales History.'**
  String get salesErrFinalizedTicket;

  /// No description provided for @salesErrCommitUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm save; re-verify before repeating.'**
  String get salesErrCommitUnknown;

  /// No description provided for @holdOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Hold Order'**
  String get holdOrderTitle;

  /// No description provided for @holdOrderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save this order aside and open a fresh ticket.'**
  String get holdOrderSubtitle;

  /// No description provided for @holdOrderLabelField.
  ///
  /// In en, this message translates to:
  /// **'Order label (optional)'**
  String get holdOrderLabelField;

  /// No description provided for @holdOrderDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard order label?'**
  String get holdOrderDiscardTitle;

  /// No description provided for @holdOrderDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'The order is not held yet; your current ticket stays intact.'**
  String get holdOrderDiscardBody;

  /// No description provided for @holdOrderDiscardButton.
  ///
  /// In en, this message translates to:
  /// **'Discard Changes'**
  String get holdOrderDiscardButton;

  /// No description provided for @holdOrderSubmit.
  ///
  /// In en, this message translates to:
  /// **'Hold & New Order'**
  String get holdOrderSubmit;

  /// No description provided for @holdOrderReverify.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Hold'**
  String get holdOrderReverify;

  /// No description provided for @holdOrderUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm hold; re-verify before retrying.'**
  String get holdOrderUnconfirmed;

  /// No description provided for @heldOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'Held Orders'**
  String get heldOrdersTitle;

  /// No description provided for @heldOrdersEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No held orders'**
  String get heldOrdersEmptyTitle;

  /// No description provided for @heldOrdersEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Hold an active ticket to resume it later.'**
  String get heldOrdersEmptyMessage;

  /// No description provided for @heldOrdersLineSummary.
  ///
  /// In en, this message translates to:
  /// **'{count} items · {date}'**
  String heldOrdersLineSummary(int count, String date);

  /// No description provided for @heldOrdersDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete {label}'**
  String heldOrdersDeleteButton(String label);

  /// No description provided for @heldOrdersDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete held order?'**
  String get heldOrdersDeleteTitle;

  /// No description provided for @heldOrdersDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'\"{label}\" will be removed from held orders; saved sales are unaffected.'**
  String heldOrdersDeleteBody(String label);

  /// No description provided for @heldOrdersDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Order'**
  String get heldOrdersDeleteConfirm;

  /// No description provided for @heldOrdersReverifyDelete.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Delete'**
  String get heldOrdersReverifyDelete;

  /// No description provided for @heldOrdersReverifyAll.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Held Orders'**
  String get heldOrdersReverifyAll;

  /// No description provided for @heldOrderAutoLabel.
  ///
  /// In en, this message translates to:
  /// **'Order {number}'**
  String heldOrderAutoLabel(int number);

  /// No description provided for @salePaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Cash Sale Confirmed'**
  String get salePaidTitle;

  /// No description provided for @salePaidBadge.
  ///
  /// In en, this message translates to:
  /// **'Paid in Cash'**
  String get salePaidBadge;

  /// No description provided for @salePaidMessage.
  ///
  /// In en, this message translates to:
  /// **'Receipt saved and inventory updated.'**
  String get salePaidMessage;

  /// No description provided for @salePaidPrint.
  ///
  /// In en, this message translates to:
  /// **'Print Receipt'**
  String get salePaidPrint;

  /// No description provided for @salePaidDetails.
  ///
  /// In en, this message translates to:
  /// **'Receipt Details'**
  String get salePaidDetails;

  /// No description provided for @salePaidNewOrderClose.
  ///
  /// In en, this message translates to:
  /// **'New Order / Close'**
  String get salePaidNewOrderClose;

  /// No description provided for @salePaidGenerateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not generate receipt. Try again.'**
  String get salePaidGenerateFailed;

  /// No description provided for @salePaidSentToPrint.
  ///
  /// In en, this message translates to:
  /// **'Receipt sent to printer.'**
  String get salePaidSentToPrint;

  /// No description provided for @salePaidPdfOpened.
  ///
  /// In en, this message translates to:
  /// **'PDF preview opened.'**
  String get salePaidPdfOpened;

  /// No description provided for @salePaidPdfShared.
  ///
  /// In en, this message translates to:
  /// **'PDF handed off to system.'**
  String get salePaidPdfShared;

  /// No description provided for @salePaidPdfSaved.
  ///
  /// In en, this message translates to:
  /// **'PDF saved.'**
  String get salePaidPdfSaved;

  /// No description provided for @salePaidCancelled.
  ///
  /// In en, this message translates to:
  /// **'Action cancelled; the sale is saved and was not duplicated.'**
  String get salePaidCancelled;

  /// No description provided for @salePaidDeliveryFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not deliver receipt; retry with the same copy.'**
  String get salePaidDeliveryFailed;

  /// No description provided for @salePaidDeliveryError.
  ///
  /// In en, this message translates to:
  /// **'Could not deliver receipt; the sale remains saved.'**
  String get salePaidDeliveryError;

  /// No description provided for @saleHistoryBreadcrumb.
  ///
  /// In en, this message translates to:
  /// **'Sales / Receipt History'**
  String get saleHistoryBreadcrumb;

  /// No description provided for @saleHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales History'**
  String get saleHistoryTitle;

  /// No description provided for @saleHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Invoices preserve the item name and price at the time of sale, even if edited later.'**
  String get saleHistorySubtitle;

  /// No description provided for @saleHistoryNewSale.
  ///
  /// In en, this message translates to:
  /// **'New Sale'**
  String get saleHistoryNewSale;

  /// No description provided for @saleHistoryQueryLabel.
  ///
  /// In en, this message translates to:
  /// **'Receipt # or item name'**
  String get saleHistoryQueryLabel;

  /// No description provided for @saleHistoryStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get saleHistoryStatusLabel;

  /// No description provided for @saleHistoryStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get saleHistoryStatusCompleted;

  /// No description provided for @saleHistoryStatusVoid.
  ///
  /// In en, this message translates to:
  /// **'Voided'**
  String get saleHistoryStatusVoid;

  /// No description provided for @saleHistoryStatusPartialReturn.
  ///
  /// In en, this message translates to:
  /// **'Partially Returned'**
  String get saleHistoryStatusPartialReturn;

  /// No description provided for @saleHistoryStatusFullReturn.
  ///
  /// In en, this message translates to:
  /// **'Fully Returned'**
  String get saleHistoryStatusFullReturn;

  /// No description provided for @saleHistoryPeriodToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get saleHistoryPeriodToday;

  /// No description provided for @saleHistoryPeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get saleHistoryPeriodMonth;

  /// No description provided for @saleHistoryInvalidFilter.
  ///
  /// In en, this message translates to:
  /// **'Check the entered date range and filters.'**
  String get saleHistoryInvalidFilter;

  /// No description provided for @saleHistoryNetMovementTitle.
  ///
  /// In en, this message translates to:
  /// **'Net Sales Movement'**
  String get saleHistoryNetMovementTitle;

  /// No description provided for @saleHistoryNetMovementNote.
  ///
  /// In en, this message translates to:
  /// **'After discounts, voids, and dated returns; not net profit.'**
  String get saleHistoryNetMovementNote;

  /// No description provided for @saleHistoryCompletedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} completed sales'**
  String saleHistoryCompletedCount(int count);

  /// No description provided for @saleHistoryVoidCount.
  ///
  /// In en, this message translates to:
  /// **'{count} voided sales'**
  String saleHistoryVoidCount(int count);

  /// No description provided for @saleHistoryRefundedBadge.
  ///
  /// In en, this message translates to:
  /// **'Period returns {amount} IQD'**
  String saleHistoryRefundedBadge(String amount);

  /// No description provided for @saleHistoryReturnsSection.
  ///
  /// In en, this message translates to:
  /// **'Returns in This Period'**
  String get saleHistoryReturnsSection;

  /// No description provided for @saleHistoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No receipts found'**
  String get saleHistoryEmptyTitle;

  /// No description provided for @saleHistoryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No sales match the current filter.'**
  String get saleHistoryEmptyMessage;

  /// No description provided for @saleHistoryViewReceipt.
  ///
  /// In en, this message translates to:
  /// **'View Receipt'**
  String get saleHistoryViewReceipt;

  /// No description provided for @saleHistoryColReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get saleHistoryColReceipt;

  /// No description provided for @saleHistoryColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get saleHistoryColDate;

  /// No description provided for @saleHistoryColItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get saleHistoryColItems;

  /// No description provided for @saleHistoryColTotal.
  ///
  /// In en, this message translates to:
  /// **'Total · IQD'**
  String get saleHistoryColTotal;

  /// No description provided for @saleHistoryColStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get saleHistoryColStatus;

  /// No description provided for @saleHistoryColAction.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get saleHistoryColAction;

  /// No description provided for @saleHistorySortingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sales history sorting is currently unavailable'**
  String get saleHistorySortingUnavailable;

  /// No description provided for @saleHistorySortingMessage.
  ///
  /// In en, this message translates to:
  /// **'Could not sort saved receipts. Your data is safe and receipts can still be opened from their source.'**
  String get saleHistorySortingMessage;

  /// No description provided for @saleHistoryNoAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved accounts'**
  String get saleHistoryNoAccountsTitle;

  /// No description provided for @saleHistoryNoAccountsMessage.
  ///
  /// In en, this message translates to:
  /// **'Open accounts to view sales history.'**
  String get saleHistoryNoAccountsMessage;

  /// No description provided for @saleHistoryNotFound.
  ///
  /// In en, this message translates to:
  /// **'Could not find the requested saved receipt.'**
  String get saleHistoryNotFound;

  /// No description provided for @saleHistoryVoidReceiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Voided Receipt'**
  String get saleHistoryVoidReceiptTitle;

  /// No description provided for @saleHistorySavedReceiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Cash Receipt'**
  String get saleHistorySavedReceiptTitle;

  /// No description provided for @saleHistoryReturnItemsButton.
  ///
  /// In en, this message translates to:
  /// **'Return Items'**
  String get saleHistoryReturnItemsButton;

  /// No description provided for @saleHistoryVoidButton.
  ///
  /// In en, this message translates to:
  /// **'Void Receipt'**
  String get saleHistoryVoidButton;

  /// No description provided for @saleHistoryPdfCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not generate PDF. Try again.'**
  String get saleHistoryPdfCreateFailed;

  /// No description provided for @saleHistoryActionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Action cancelled; receipt unchanged.'**
  String get saleHistoryActionCancelled;

  /// No description provided for @saleHistoryDeliveryFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete action. Retry with the same copy.'**
  String get saleHistoryDeliveryFailed;

  /// No description provided for @saleHistoryDeliveryError.
  ///
  /// In en, this message translates to:
  /// **'Could not create or send document. Receipt unchanged.'**
  String get saleHistoryDeliveryError;

  /// No description provided for @saleHistoryReturnDateLine.
  ///
  /// In en, this message translates to:
  /// **'Return {date}'**
  String saleHistoryReturnDateLine(String date);

  /// No description provided for @saleHistoryRestocked.
  ///
  /// In en, this message translates to:
  /// **'Restocked'**
  String get saleHistoryRestocked;

  /// No description provided for @saleHistoryNotRestocked.
  ///
  /// In en, this message translates to:
  /// **'Not restocked'**
  String get saleHistoryNotRestocked;

  /// No description provided for @saleHistoryVoidDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Void Receipt {number}'**
  String saleHistoryVoidDialogTitle(String number);

  /// No description provided for @saleHistoryVoidDialogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restores stock and excludes this receipt from sales totals.'**
  String get saleHistoryVoidDialogSubtitle;

  /// No description provided for @saleHistoryVoidWarning.
  ///
  /// In en, this message translates to:
  /// **'Confirm the customer refund; the sale is reversed on its original sale date.'**
  String get saleHistoryVoidWarning;

  /// No description provided for @saleHistoryVoidReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Void reason'**
  String get saleHistoryVoidReasonLabel;

  /// No description provided for @saleHistoryVoidReverify.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Void'**
  String get saleHistoryVoidReverify;

  /// No description provided for @saleHistoryVoidConfirm.
  ///
  /// In en, this message translates to:
  /// **'Void Sale & Return Stock'**
  String get saleHistoryVoidConfirm;

  /// No description provided for @saleReturnDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Return for Receipt {number}'**
  String saleReturnDialogTitle(String number);

  /// No description provided for @saleReturnDialogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Cash refund from daily register while keeping the original receipt.'**
  String get saleReturnDialogSubtitle;

  /// No description provided for @saleReturnDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get saleReturnDiscardTitle;

  /// No description provided for @saleReturnDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'The return is not saved yet; closing leaves the receipt unchanged.'**
  String get saleReturnDiscardBody;

  /// No description provided for @saleReturnIntro.
  ///
  /// In en, this message translates to:
  /// **'Select returned quantities. Refund is calculated from the original sale price after proportional discount; the original receipt stays intact.'**
  String get saleReturnIntro;

  /// No description provided for @saleReturnAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available to return: {quantity} {unit}'**
  String saleReturnAvailable(String quantity, String unit);

  /// No description provided for @saleReturnQtyLabel.
  ///
  /// In en, this message translates to:
  /// **'Return qty for {name}'**
  String saleReturnQtyLabel(String name);

  /// No description provided for @saleReturnRestock.
  ///
  /// In en, this message translates to:
  /// **'Return to stock'**
  String get saleReturnRestock;

  /// No description provided for @saleReturnRestockUntracked.
  ///
  /// In en, this message translates to:
  /// **'Return to stock · untracked'**
  String get saleReturnRestockUntracked;

  /// No description provided for @saleReturnDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Return date'**
  String get saleReturnDateLabel;

  /// No description provided for @saleReturnDateError.
  ///
  /// In en, this message translates to:
  /// **'Choose a date between the sale date and today.'**
  String get saleReturnDateError;

  /// No description provided for @saleReturnReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Return reason'**
  String get saleReturnReasonLabel;

  /// No description provided for @saleReturnEnterQtyPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity to preview the refund amount.'**
  String get saleReturnEnterQtyPrompt;

  /// No description provided for @saleReturnRefundAmount.
  ///
  /// In en, this message translates to:
  /// **'Refund amount: {amount} IQD'**
  String saleReturnRefundAmount(String amount);

  /// No description provided for @saleReturnDailyCashNote.
  ///
  /// In en, this message translates to:
  /// **'Refunded from daily cash on the return date; does not deduct from the cashbox.'**
  String get saleReturnDailyCashNote;

  /// No description provided for @saleReturnConfirmCheckbox.
  ///
  /// In en, this message translates to:
  /// **'I confirm refunding the displayed amount to the customer from daily cash'**
  String get saleReturnConfirmCheckbox;

  /// No description provided for @saleReturnUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Recording returns is currently unavailable for this account.'**
  String get saleReturnUnavailable;

  /// No description provided for @saleReturnReverify.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Return'**
  String get saleReturnReverify;

  /// No description provided for @saleReturnSubmit.
  ///
  /// In en, this message translates to:
  /// **'Record Return & Refund'**
  String get saleReturnSubmit;

  /// No description provided for @saleReturnPreviewError.
  ///
  /// In en, this message translates to:
  /// **'Check available quantities; you cannot return more than sold.'**
  String get saleReturnPreviewError;

  /// No description provided for @saleReturnInputError.
  ///
  /// In en, this message translates to:
  /// **'Verify date, reason, and quantities before saving.'**
  String get saleReturnInputError;

  /// No description provided for @saleReturnErrCashConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm the customer refund amount before saving.'**
  String get saleReturnErrCashConfirm;

  /// No description provided for @saleReturnErrNoJournal.
  ///
  /// In en, this message translates to:
  /// **'No eligible original posting found for this receipt; return not recorded.'**
  String get saleReturnErrNoJournal;

  /// No description provided for @saleReturnErrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Recording returns is currently unavailable for this account.'**
  String get saleReturnErrUnavailable;

  /// No description provided for @saleReturnErrCommitUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm save. Re-verify before repeating the refund.'**
  String get saleReturnErrCommitUnknown;

  /// No description provided for @saleReturnErrStale.
  ///
  /// In en, this message translates to:
  /// **'Accounts changed; reopen the receipt from the current account.'**
  String get saleReturnErrStale;

  /// No description provided for @saleReturnErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Could not save return; your inputs are kept. Check quantities, date, and reason.'**
  String get saleReturnErrGeneric;

  /// No description provided for @inventoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventoryTitle;

  /// No description provided for @inventorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sellable products and stock levels. Each completed sale deducts stock automatically.'**
  String get inventorySubtitle;

  /// No description provided for @inventoryLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading inventory...'**
  String get inventoryLoading;

  /// No description provided for @inventoryNoAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved accounts'**
  String get inventoryNoAccountsTitle;

  /// No description provided for @inventoryNoAccountsMessage.
  ///
  /// In en, this message translates to:
  /// **'Open Settings to set up accounts or import a backup.'**
  String get inventoryNoAccountsMessage;

  /// No description provided for @inventoryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Inventory items will appear here once added.'**
  String get inventoryEmptyMessage;

  /// No description provided for @inventoryAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get inventoryAddProduct;

  /// No description provided for @inventoryLowStockAlert.
  ///
  /// In en, this message translates to:
  /// **'{count} items need restocking'**
  String inventoryLowStockAlert(int count);

  /// No description provided for @inventoryShowLowStock.
  ///
  /// In en, this message translates to:
  /// **'Show Low Stock'**
  String get inventoryShowLowStock;

  /// No description provided for @inventoryOpenSales.
  ///
  /// In en, this message translates to:
  /// **'Open Sales'**
  String get inventoryOpenSales;

  /// No description provided for @inventorySearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search items'**
  String get inventorySearchLabel;

  /// No description provided for @inventorySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, code, or group...'**
  String get inventorySearchHint;

  /// No description provided for @inventoryStatusFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get inventoryStatusFilterLabel;

  /// No description provided for @inventoryFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get inventoryFilterActive;

  /// No description provided for @inventoryFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get inventoryFilterAll;

  /// No description provided for @inventoryFilterLow.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get inventoryFilterLow;

  /// No description provided for @inventoryFilterOut.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get inventoryFilterOut;

  /// No description provided for @inventoryFilterArchived.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get inventoryFilterArchived;

  /// No description provided for @inventoryGroupFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get inventoryGroupFilterLabel;

  /// No description provided for @inventoryFirstProductTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your first menu item'**
  String get inventoryFirstProductTitle;

  /// No description provided for @inventoryFirstProductMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter a name, selling price, and opening quantity to start selling.'**
  String get inventoryFirstProductMessage;

  /// No description provided for @inventoryNoMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching items'**
  String get inventoryNoMatchTitle;

  /// No description provided for @inventoryNoMatchMessage.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term or status filter.'**
  String get inventoryNoMatchMessage;

  /// No description provided for @inventoryColProduct.
  ///
  /// In en, this message translates to:
  /// **'Item / Code'**
  String get inventoryColProduct;

  /// No description provided for @inventoryColPrice.
  ///
  /// In en, this message translates to:
  /// **'Price · IQD'**
  String get inventoryColPrice;

  /// No description provided for @inventoryColAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get inventoryColAvailable;

  /// No description provided for @inventoryColStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get inventoryColStatus;

  /// No description provided for @inventoryColActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get inventoryColActions;

  /// No description provided for @inventoryGeneralGroup.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get inventoryGeneralGroup;

  /// No description provided for @inventoryUntracked.
  ///
  /// In en, this message translates to:
  /// **'Untracked'**
  String get inventoryUntracked;

  /// No description provided for @inventoryMovementButton.
  ///
  /// In en, this message translates to:
  /// **'Restock / Adjust'**
  String get inventoryMovementButton;

  /// No description provided for @inventoryHistoryButton.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get inventoryHistoryButton;

  /// No description provided for @inventoryPaginationCaption.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {pageCount} ({total} items total)'**
  String inventoryPaginationCaption(int page, int pageCount, int total);

  /// No description provided for @inventoryFooterNote.
  ///
  /// In en, this message translates to:
  /// **'Inventory tracks sellable menu items in their own units. Supplier materials and purchase invoices are separate; record received stock or prepared batches here as a restock.'**
  String get inventoryFooterNote;

  /// No description provided for @inventoryCardPrice.
  ///
  /// In en, this message translates to:
  /// **'Price: {price} IQD'**
  String inventoryCardPrice(String price);

  /// No description provided for @inventoryCardAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available: {quantity} {unit}'**
  String inventoryCardAvailable(String quantity, String unit);

  /// No description provided for @productStatusDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get productStatusDisabled;

  /// No description provided for @productStatusUntracked.
  ///
  /// In en, this message translates to:
  /// **'Untracked'**
  String get productStatusUntracked;

  /// No description provided for @productStatusOut.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get productStatusOut;

  /// No description provided for @productStatusLow.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get productStatusLow;

  /// No description provided for @productStatusInStock.
  ///
  /// In en, this message translates to:
  /// **'In Stock'**
  String get productStatusInStock;

  /// No description provided for @productDialogAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get productDialogAddTitle;

  /// No description provided for @productDialogEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get productDialogEditTitle;

  /// No description provided for @productDialogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Selling price and stock are independent from supplier materials.'**
  String get productDialogSubtitle;

  /// No description provided for @productNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Item name'**
  String get productNameLabel;

  /// No description provided for @productCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code / Barcode (optional)'**
  String get productCodeLabel;

  /// No description provided for @productUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get productUnitLabel;

  /// No description provided for @productUnitLockedHelper.
  ///
  /// In en, this message translates to:
  /// **'Unit is locked because history exists'**
  String get productUnitLockedHelper;

  /// No description provided for @productGroupLabel.
  ///
  /// In en, this message translates to:
  /// **'Group (optional)'**
  String get productGroupLabel;

  /// No description provided for @productPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Selling price · IQD'**
  String get productPriceLabel;

  /// No description provided for @productPhotoSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Reference photo'**
  String get productPhotoSectionTitle;

  /// No description provided for @productPhotoSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected photo: {label}'**
  String productPhotoSelected(String label);

  /// No description provided for @productPhotoNone.
  ///
  /// In en, this message translates to:
  /// **'No reference photo'**
  String get productPhotoNone;

  /// No description provided for @productChoosePhotoTooltip.
  ///
  /// In en, this message translates to:
  /// **'Choose {label} photo'**
  String productChoosePhotoTooltip(String label);

  /// No description provided for @productNoPhoto.
  ///
  /// In en, this message translates to:
  /// **'No photo'**
  String get productNoPhoto;

  /// No description provided for @productTrackStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Track quantity for this item'**
  String get productTrackStockLabel;

  /// No description provided for @productTrackStockLocked.
  ///
  /// In en, this message translates to:
  /// **'Tracking is locked because stock movements or sales exist.'**
  String get productTrackStockLocked;

  /// No description provided for @productTrackStockHint.
  ///
  /// In en, this message translates to:
  /// **'Disable tracking for made-to-order dishes without fixed stock counts. Once movements are recorded, tracking cannot be changed.'**
  String get productTrackStockHint;

  /// No description provided for @productOpeningQtyLabel.
  ///
  /// In en, this message translates to:
  /// **'Opening quantity'**
  String get productOpeningQtyLabel;

  /// No description provided for @productOpeningDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Opening date'**
  String get productOpeningDateLabel;

  /// No description provided for @productOpeningNoteDefault.
  ///
  /// In en, this message translates to:
  /// **'Opening stock'**
  String get productOpeningNoteDefault;

  /// No description provided for @productMinStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Low-stock alert threshold'**
  String get productMinStockLabel;

  /// No description provided for @productMinStockLongLabel.
  ///
  /// In en, this message translates to:
  /// **'Alert when stock falls to (minimum level)'**
  String get productMinStockLongLabel;

  /// No description provided for @productRestoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore to Active Sales'**
  String get productRestoreAction;

  /// No description provided for @productDisableAction.
  ///
  /// In en, this message translates to:
  /// **'Temporarily Disable Item'**
  String get productDisableAction;

  /// No description provided for @productDisabledHint.
  ///
  /// In en, this message translates to:
  /// **'This item is disabled and hidden from the sales screen.'**
  String get productDisabledHint;

  /// No description provided for @productActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Disabling hides the item from sales while preserving all historical records.'**
  String get productActiveHint;

  /// No description provided for @productErrNegativePrice.
  ///
  /// In en, this message translates to:
  /// **'Selling price cannot be negative.'**
  String get productErrNegativePrice;

  /// No description provided for @productErrInvalidPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid selling price within allowed limits.'**
  String get productErrInvalidPrice;

  /// No description provided for @productErrInvalidMinStock.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid minimum stock threshold within allowed limits.'**
  String get productErrInvalidMinStock;

  /// No description provided for @productErrInvalidOpeningDate.
  ///
  /// In en, this message translates to:
  /// **'Opening stock date is invalid.'**
  String get productErrInvalidOpeningDate;

  /// No description provided for @productErrCancelled.
  ///
  /// In en, this message translates to:
  /// **'Save cancelled.'**
  String get productErrCancelled;

  /// No description provided for @photoBeefKebab.
  ///
  /// In en, this message translates to:
  /// **'Beef Kebab'**
  String get photoBeefKebab;

  /// No description provided for @photoChickenKebab.
  ///
  /// In en, this message translates to:
  /// **'Chicken Kebab'**
  String get photoChickenKebab;

  /// No description provided for @photoGrilledChicken.
  ///
  /// In en, this message translates to:
  /// **'Grilled Chicken'**
  String get photoGrilledChicken;

  /// No description provided for @photoDulaimiya.
  ///
  /// In en, this message translates to:
  /// **'Dulaimiya'**
  String get photoDulaimiya;

  /// No description provided for @photoRedRice.
  ///
  /// In en, this message translates to:
  /// **'Red Rice'**
  String get photoRedRice;

  /// No description provided for @photoAppetizers.
  ///
  /// In en, this message translates to:
  /// **'Appetizers'**
  String get photoAppetizers;

  /// No description provided for @photoWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get photoWater;

  /// No description provided for @photoCola.
  ///
  /// In en, this message translates to:
  /// **'Soft Drink'**
  String get photoCola;

  /// No description provided for @stockMovementTitle.
  ///
  /// In en, this message translates to:
  /// **'Restock or Adjust Inventory'**
  String get stockMovementTitle;

  /// No description provided for @stockMovementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{name} · Available {quantity} {unit}'**
  String stockMovementSubtitle(String name, String quantity, String unit);

  /// No description provided for @stockKindRestock.
  ///
  /// In en, this message translates to:
  /// **'Restock'**
  String get stockKindRestock;

  /// No description provided for @stockKindAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get stockKindAdjustment;

  /// No description provided for @stockKindLoss.
  ///
  /// In en, this message translates to:
  /// **'Spoilage / Waste'**
  String get stockKindLoss;

  /// No description provided for @stockKindOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get stockKindOpening;

  /// No description provided for @stockKindReversal.
  ///
  /// In en, this message translates to:
  /// **'Reversal'**
  String get stockKindReversal;

  /// No description provided for @stockKindSale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get stockKindSale;

  /// No description provided for @stockKindReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get stockKindReturn;

  /// No description provided for @stockMovementTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Movement type'**
  String get stockMovementTypeLabel;

  /// No description provided for @stockMovementQtyPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please enter a movement quantity.'**
  String get stockMovementQtyPrompt;

  /// No description provided for @stockMovementQtyAdjustmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity (positive to add, negative to deduct)'**
  String get stockMovementQtyAdjustmentLabel;

  /// No description provided for @stockMovementQtyAdjustmentShort.
  ///
  /// In en, this message translates to:
  /// **'Quantity (+ or -)'**
  String get stockMovementQtyAdjustmentShort;

  /// No description provided for @stockMovementQtyAdjustmentHint.
  ///
  /// In en, this message translates to:
  /// **'+10 or -5'**
  String get stockMovementQtyAdjustmentHint;

  /// No description provided for @stockMovementQtyUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity ({unit})'**
  String stockMovementQtyUnitLabel(String unit);

  /// No description provided for @stockMovementInvalidDate.
  ///
  /// In en, this message translates to:
  /// **'Invalid movement date (use YYYY-MM-DD).'**
  String get stockMovementInvalidDate;

  /// No description provided for @stockMovementReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'A reason is required for adjustments or spoilage/waste.'**
  String get stockMovementReasonRequired;

  /// No description provided for @stockMovementLossPrefix.
  ///
  /// In en, this message translates to:
  /// **'Loss: {notes}'**
  String stockMovementLossPrefix(String notes);

  /// No description provided for @stockMovementReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason (required)'**
  String get stockMovementReasonLabel;

  /// No description provided for @stockMovementHintLoss.
  ///
  /// In en, this message translates to:
  /// **'e.g., Spoiled during prep'**
  String get stockMovementHintLoss;

  /// No description provided for @stockMovementHintAdjustment.
  ///
  /// In en, this message translates to:
  /// **'e.g., Physical stock count'**
  String get stockMovementHintAdjustment;

  /// No description provided for @stockMovementHintRestock.
  ///
  /// In en, this message translates to:
  /// **'Purchase delivery or kitchen prep batch'**
  String get stockMovementHintRestock;

  /// No description provided for @stockMovementInfoNote.
  ///
  /// In en, this message translates to:
  /// **'This records quantity only; purchase costs and supplier payments stay in Purchase Invoices and Payments.'**
  String get stockMovementInfoNote;

  /// No description provided for @stockHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Stock History'**
  String get stockHistoryTitle;

  /// No description provided for @stockHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'{name} · Available as of {date}: {quantity} {unit}'**
  String stockHistorySubtitle(
    String name,
    String date,
    String quantity,
    String unit,
  );

  /// No description provided for @stockHistoryInfoBanner.
  ///
  /// In en, this message translates to:
  /// **'Ordered by movement date then entry time. Future entries are tagged; voided sales do not deduct stock, and returns restock only selected items.'**
  String get stockHistoryInfoBanner;

  /// No description provided for @stockHistoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No recorded movements'**
  String get stockHistoryEmptyTitle;

  /// No description provided for @stockHistoryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No stock entries or sales have been recorded for this item yet.'**
  String get stockHistoryEmptyMessage;

  /// No description provided for @stockHistoryFutureBadge.
  ///
  /// In en, this message translates to:
  /// **'Future Entry'**
  String get stockHistoryFutureBadge;

  /// No description provided for @stockHistoryRunningBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance: {quantity} {unit}'**
  String stockHistoryRunningBalance(String quantity, String unit);

  /// No description provided for @stockHistoryViewSale.
  ///
  /// In en, this message translates to:
  /// **'View Sale · {id}'**
  String stockHistoryViewSale(String id);

  /// No description provided for @stockHistoryViewReturn.
  ///
  /// In en, this message translates to:
  /// **'View Return · {id}'**
  String stockHistoryViewReturn(String id);

  /// No description provided for @stockHistoryReverseAction.
  ///
  /// In en, this message translates to:
  /// **'Reverse Entry'**
  String get stockHistoryReverseAction;

  /// No description provided for @stockHistoryColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get stockHistoryColDate;

  /// No description provided for @stockHistoryColMovement.
  ///
  /// In en, this message translates to:
  /// **'Movement'**
  String get stockHistoryColMovement;

  /// No description provided for @stockHistoryColBalanceAfter.
  ///
  /// In en, this message translates to:
  /// **'Balance After'**
  String get stockHistoryColBalanceAfter;

  /// No description provided for @stockHistoryColSource.
  ///
  /// In en, this message translates to:
  /// **'Source / Details'**
  String get stockHistoryColSource;

  /// No description provided for @stockHistoryColAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get stockHistoryColAction;

  /// No description provided for @stockHistoryPagination.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {pageCount} ({total} entries total)'**
  String stockHistoryPagination(int page, int pageCount, int total);

  /// No description provided for @stockHistorySaleNotFound.
  ///
  /// In en, this message translates to:
  /// **'Could not find the saved receipt; reload accounts.'**
  String get stockHistorySaleNotFound;

  /// No description provided for @stockHistorySaleOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open receipt details right now.'**
  String get stockHistorySaleOpenError;

  /// No description provided for @stockHistoryStaleReload.
  ///
  /// In en, this message translates to:
  /// **'Accounts changed; reload stock history.'**
  String get stockHistoryStaleReload;

  /// No description provided for @stockHistoryReturnSaleMissing.
  ///
  /// In en, this message translates to:
  /// **'Could not find the original receipt for this return.'**
  String get stockHistoryReturnSaleMissing;

  /// No description provided for @stockHistoryReversalDetail.
  ///
  /// In en, this message translates to:
  /// **'Correction for entry: {id}{note}'**
  String stockHistoryReversalDetail(String id, String note);

  /// No description provided for @stockHistorySaleDetail.
  ///
  /// In en, this message translates to:
  /// **'Sale receipt ID: {id}'**
  String stockHistorySaleDetail(String id);

  /// No description provided for @stockHistoryReturnDetail.
  ///
  /// In en, this message translates to:
  /// **'Sale return ID: {id}'**
  String stockHistoryReturnDetail(String id);

  /// No description provided for @stockReversalTitle.
  ///
  /// In en, this message translates to:
  /// **'Correct Stock Movement'**
  String get stockReversalTitle;

  /// No description provided for @stockReversalEnterReason.
  ///
  /// In en, this message translates to:
  /// **'Please enter a correction reason.'**
  String get stockReversalEnterReason;

  /// No description provided for @stockReversalCancelled.
  ///
  /// In en, this message translates to:
  /// **'Correction cancelled.'**
  String get stockReversalCancelled;

  /// No description provided for @stockReversalExplanation.
  ///
  /// In en, this message translates to:
  /// **'Reverses quantity {quantity} on its original date {date}, keeping the original entry intact. You can then record the right quantity.'**
  String stockReversalExplanation(String quantity, String date);

  /// No description provided for @stockReversalReasonHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Data entry typo'**
  String get stockReversalReasonHint;

  /// No description provided for @stockReversalSubmit.
  ///
  /// In en, this message translates to:
  /// **'Record Correction'**
  String get stockReversalSubmit;

  /// No description provided for @catalogErrMissingProduct.
  ///
  /// In en, this message translates to:
  /// **'Item was not found.'**
  String get catalogErrMissingProduct;

  /// No description provided for @catalogErrDuplicateProduct.
  ///
  /// In en, this message translates to:
  /// **'An item with this code or name already exists.'**
  String get catalogErrDuplicateProduct;

  /// No description provided for @catalogErrStaleRevision.
  ///
  /// In en, this message translates to:
  /// **'Saved data changed; reload before continuing.'**
  String get catalogErrStaleRevision;

  /// No description provided for @catalogErrBusy.
  ///
  /// In en, this message translates to:
  /// **'Another operation is in progress; please wait.'**
  String get catalogErrBusy;

  /// No description provided for @catalogErrDisposed.
  ///
  /// In en, this message translates to:
  /// **'Form was closed.'**
  String get catalogErrDisposed;

  /// No description provided for @catalogErrInvalidOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening stock quantity is invalid for a new item.'**
  String get catalogErrInvalidOpening;

  /// No description provided for @catalogErrMissingStockEntry.
  ///
  /// In en, this message translates to:
  /// **'Requested stock movement was not found.'**
  String get catalogErrMissingStockEntry;

  /// No description provided for @catalogErrInvalidReversal.
  ///
  /// In en, this message translates to:
  /// **'Cannot reverse movement; it was already reversed or would leave negative stock.'**
  String get catalogErrInvalidReversal;

  /// No description provided for @catalogErrInvalidQuantity.
  ///
  /// In en, this message translates to:
  /// **'Entered quantity is invalid.'**
  String get catalogErrInvalidQuantity;

  /// No description provided for @catalogErrInsufficientStock.
  ///
  /// In en, this message translates to:
  /// **'Insufficient stock available for this movement.'**
  String get catalogErrInsufficientStock;

  /// No description provided for @catalogErrCommitUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm save; re-verify accounts.'**
  String get catalogErrCommitUnknown;

  /// No description provided for @catalogErrInvalidPhoto.
  ///
  /// In en, this message translates to:
  /// **'Selected item photo is not supported.'**
  String get catalogErrInvalidPhoto;

  /// No description provided for @catalogErrRequiredName.
  ///
  /// In en, this message translates to:
  /// **'Item name is required.'**
  String get catalogErrRequiredName;

  /// No description provided for @catalogErrRequiredReason.
  ///
  /// In en, this message translates to:
  /// **'A movement or correction reason is required.'**
  String get catalogErrRequiredReason;

  /// No description provided for @catalogErrZeroQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity must be non-zero.'**
  String get catalogErrZeroQuantity;

  /// No description provided for @catalogErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Could not save change; your inputs are kept. Please retry.'**
  String get catalogErrGeneric;

  /// No description provided for @dailyCashTitle.
  ///
  /// In en, this message translates to:
  /// **'Cashbox'**
  String get dailyCashTitle;

  /// No description provided for @dailyExpensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Expenses'**
  String get dailyExpensesTitle;

  /// No description provided for @dailyPrevDayTooltip.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get dailyPrevDayTooltip;

  /// No description provided for @dailyNextDayTooltip.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get dailyNextDayTooltip;

  /// No description provided for @dailyFixDateButton.
  ///
  /// In en, this message translates to:
  /// **'Correct Date'**
  String get dailyFixDateButton;

  /// No description provided for @dailyReviewDayButton.
  ///
  /// In en, this message translates to:
  /// **'Day Review'**
  String get dailyReviewDayButton;

  /// No description provided for @dailyCashDirectButton.
  ///
  /// In en, this message translates to:
  /// **'Direct Deposit / Withdrawal'**
  String get dailyCashDirectButton;

  /// No description provided for @dailyAddExpenseButton.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get dailyAddExpenseButton;

  /// No description provided for @dailyCategoriesButton.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get dailyCategoriesButton;

  /// No description provided for @dailyCashBalanceHeading.
  ///
  /// In en, this message translates to:
  /// **'Cashbox Balance: {amount}'**
  String dailyCashBalanceHeading(String amount);

  /// No description provided for @dailyCashExternalMappingNote.
  ///
  /// In en, this message translates to:
  /// **'External deposits and withdrawals require an approved offsetting account before posting.'**
  String get dailyCashExternalMappingNote;

  /// No description provided for @dailyCashTypeDeposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get dailyCashTypeDeposit;

  /// No description provided for @dailyCashTypeWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal'**
  String get dailyCashTypeWithdrawal;

  /// No description provided for @dailyCashOrderingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Cashbox movement sorting is currently unavailable. Account data is safe.'**
  String get dailyCashOrderingUnavailable;

  /// No description provided for @dailyCashNoMovements.
  ///
  /// In en, this message translates to:
  /// **'No movements match the current filter.'**
  String get dailyCashNoMovements;

  /// No description provided for @dailyCashBalanceAfter.
  ///
  /// In en, this message translates to:
  /// **'Balance after movement: {amount}'**
  String dailyCashBalanceAfter(String amount);

  /// No description provided for @dailyCashEditTransferTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit transfer'**
  String get dailyCashEditTransferTooltip;

  /// No description provided for @dailyCashEditMovementTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit movement'**
  String get dailyCashEditMovementTooltip;

  /// No description provided for @dailyCashOpenPaymentTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open payment'**
  String get dailyCashOpenPaymentTooltip;

  /// No description provided for @dailyCashOpenExpenseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open expense'**
  String get dailyCashOpenExpenseTooltip;

  /// No description provided for @dailyNetSalesLine.
  ///
  /// In en, this message translates to:
  /// **'Net sales collection for day after returns: {amount}'**
  String dailyNetSalesLine(String amount);

  /// No description provided for @dailyMetricDailySpent.
  ///
  /// In en, this message translates to:
  /// **'Daily Register Spent'**
  String get dailyMetricDailySpent;

  /// No description provided for @dailyMetricTotalBalance.
  ///
  /// In en, this message translates to:
  /// **'Daily Total Balance'**
  String get dailyMetricTotalBalance;

  /// No description provided for @dailyMetricExpensesTotal.
  ///
  /// In en, this message translates to:
  /// **'Total Daily Expenses'**
  String get dailyMetricExpensesTotal;

  /// No description provided for @dailyEditTotalBalanceButton.
  ///
  /// In en, this message translates to:
  /// **'Edit Total Balance'**
  String get dailyEditTotalBalanceButton;

  /// No description provided for @dailyEditExpensesTotalButton.
  ///
  /// In en, this message translates to:
  /// **'Edit Expenses Total'**
  String get dailyEditExpensesTotalButton;

  /// No description provided for @dailyDailyExpensesPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Register Expenses'**
  String get dailyDailyExpensesPanelTitle;

  /// No description provided for @dailyCashboxExpensesPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cashbox Expenses'**
  String get dailyCashboxExpensesPanelTitle;

  /// No description provided for @dailyNoExpensesForDay.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded for this day.'**
  String get dailyNoExpensesForDay;

  /// No description provided for @dailyEditExpenseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit expense'**
  String get dailyEditExpenseTooltip;

  /// No description provided for @dailyCashboxExpensesTotalMetric.
  ///
  /// In en, this message translates to:
  /// **'Total Cashbox Expenses'**
  String get dailyCashboxExpensesTotalMetric;

  /// No description provided for @dailyRemainingCashMetric.
  ///
  /// In en, this message translates to:
  /// **'Remaining Daily Cash'**
  String get dailyRemainingCashMetric;

  /// No description provided for @dailyRecordRemainingButton.
  ///
  /// In en, this message translates to:
  /// **'Record Remaining Cash'**
  String get dailyRecordRemainingButton;

  /// No description provided for @dailyTransferRemainingNote.
  ///
  /// In en, this message translates to:
  /// **'Transfers to the cashbox deduct from this remaining cash.'**
  String get dailyTransferRemainingNote;

  /// No description provided for @dailyTransferToCashboxButton.
  ///
  /// In en, this message translates to:
  /// **'Transfer to Cashbox'**
  String get dailyTransferToCashboxButton;

  /// No description provided for @dailyChickenTitle.
  ///
  /// In en, this message translates to:
  /// **'Chicken Count'**
  String get dailyChickenTitle;

  /// No description provided for @dailyChickenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Counts only · excluded from financial totals'**
  String get dailyChickenSubtitle;

  /// No description provided for @dailyChickenUsed.
  ///
  /// In en, this message translates to:
  /// **'Chickens used: {value}'**
  String dailyChickenUsed(String value);

  /// No description provided for @dailyChickenLeft.
  ///
  /// In en, this message translates to:
  /// **'Chickens remaining: {value}'**
  String dailyChickenLeft(String value);

  /// No description provided for @dailyChickenEditButton.
  ///
  /// In en, this message translates to:
  /// **'Edit Counts'**
  String get dailyChickenEditButton;

  /// No description provided for @dailyReportExportRetryToast.
  ///
  /// In en, this message translates to:
  /// **'Could not export report; report stays ready to retry.'**
  String get dailyReportExportRetryToast;

  /// No description provided for @dailyReportPrepareFailedToast.
  ///
  /// In en, this message translates to:
  /// **'Could not prepare report.'**
  String get dailyReportPrepareFailedToast;

  /// No description provided for @dailyReportCollationFailedToast.
  ///
  /// In en, this message translates to:
  /// **'Report unavailable right now; sorting requires an active collation service.'**
  String get dailyReportCollationFailedToast;

  /// No description provided for @dailyPaymentNotFoundToast.
  ///
  /// In en, this message translates to:
  /// **'Could not find the saved payment for this entry.'**
  String get dailyPaymentNotFoundToast;

  /// No description provided for @dailyPaymentNoteDebt.
  ///
  /// In en, this message translates to:
  /// **'Debt'**
  String get dailyPaymentNoteDebt;

  /// No description provided for @dailyPaymentNoteInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number}'**
  String dailyPaymentNoteInvoice(String number);

  /// No description provided for @dailyPaymentNoteInvoiceDebt.
  ///
  /// In en, this message translates to:
  /// **' · Debt {debt} IQD'**
  String dailyPaymentNoteInvoiceDebt(String debt);

  /// No description provided for @dailyPaymentNoteLine.
  ///
  /// In en, this message translates to:
  /// **'Payment to {supplier} · {target}'**
  String dailyPaymentNoteLine(String supplier, String target);

  /// No description provided for @dailyDefaultSupplierName.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get dailyDefaultSupplierName;

  /// No description provided for @categoriesBreadcrumb.
  ///
  /// In en, this message translates to:
  /// **'Expenses / Categories'**
  String get categoriesBreadcrumb;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesTitle;

  /// No description provided for @categoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose primary or additional for each category. Changes save automatically.'**
  String get categoriesSubtitle;

  /// No description provided for @categoriesAddButton.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get categoriesAddButton;

  /// No description provided for @categoriesSaveFailedToast.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Previous classification kept; reload accounts before retrying.'**
  String get categoriesSaveFailedToast;

  /// No description provided for @categoriesSaveFailedBanner.
  ///
  /// In en, this message translates to:
  /// **'Could not save change; saved data remains untouched.'**
  String get categoriesSaveFailedBanner;

  /// No description provided for @categoriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No categories yet. Add one to get started.'**
  String get categoriesEmpty;

  /// No description provided for @categoriesTypePrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get categoriesTypePrimary;

  /// No description provided for @categoriesTypeAdditional.
  ///
  /// In en, this message translates to:
  /// **'Additional'**
  String get categoriesTypeAdditional;

  /// No description provided for @categoriesBuiltInLabel.
  ///
  /// In en, this message translates to:
  /// **'Built-in category'**
  String get categoriesBuiltInLabel;

  /// No description provided for @categoriesEditEnable.
  ///
  /// In en, this message translates to:
  /// **'Edit / Enable'**
  String get categoriesEditEnable;

  /// No description provided for @categoriesEditDisable.
  ///
  /// In en, this message translates to:
  /// **'Edit / Disable'**
  String get categoriesEditDisable;

  /// No description provided for @categoriesDialogEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get categoriesDialogEditTitle;

  /// No description provided for @categoriesDialogAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get categoriesDialogAddTitle;

  /// No description provided for @categoriesDialogHintText.
  ///
  /// In en, this message translates to:
  /// **'Category names are saved and appear across all days.'**
  String get categoriesDialogHintText;

  /// No description provided for @categoriesNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get categoriesNameLabel;

  /// No description provided for @categoriesNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g., Gas, Supplies, Wages...'**
  String get categoriesNamePlaceholder;

  /// No description provided for @categoriesTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Category type'**
  String get categoriesTypeLabel;

  /// No description provided for @categoriesActiveToggle.
  ///
  /// In en, this message translates to:
  /// **'Category active'**
  String get categoriesActiveToggle;

  /// No description provided for @categoriesDialogFooterNote.
  ///
  /// In en, this message translates to:
  /// **'Each category accepts an amount and optional notes.'**
  String get categoriesDialogFooterNote;

  /// No description provided for @categoriesSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Category'**
  String get categoriesSaveButton;

  /// No description provided for @categoriesSavingButton.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get categoriesSavingButton;

  /// No description provided for @categoriesErrInvalidName.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid category name (up to 80 characters).'**
  String get categoriesErrInvalidName;

  /// No description provided for @categoriesErrDuplicateName.
  ///
  /// In en, this message translates to:
  /// **'A category with this name already exists.'**
  String get categoriesErrDuplicateName;

  /// No description provided for @categoriesErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Your inputs are kept; reload accounts before retrying.'**
  String get categoriesErrGeneric;

  /// No description provided for @expenseDialogAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get expenseDialogAddTitle;

  /// No description provided for @expenseDialogEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Expense'**
  String get expenseDialogEditTitle;

  /// No description provided for @expenseDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete expense?'**
  String get expenseDeleteTitle;

  /// No description provided for @expenseDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The expense will be removed from this day\'s register. Correction audit trail is preserved.'**
  String get expenseDeleteBody;

  /// No description provided for @expenseDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Expense'**
  String get expenseDeleteButton;

  /// No description provided for @expenseDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date (YYYY-MM-DD)'**
  String get expenseDateLabel;

  /// No description provided for @expenseCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get expenseCategoryLabel;

  /// No description provided for @expenseFundingLabel.
  ///
  /// In en, this message translates to:
  /// **'Funding source'**
  String get expenseFundingLabel;

  /// No description provided for @expenseFundingDaily.
  ///
  /// In en, this message translates to:
  /// **'From Daily Register'**
  String get expenseFundingDaily;

  /// No description provided for @expenseFundingCash.
  ///
  /// In en, this message translates to:
  /// **'From Cashbox'**
  String get expenseFundingCash;

  /// No description provided for @expenseFundingShared.
  ///
  /// In en, this message translates to:
  /// **'Split (Daily + Cashbox)'**
  String get expenseFundingShared;

  /// No description provided for @expenseDailyShareLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily share · IQD'**
  String get expenseDailyShareLabel;

  /// No description provided for @expenseCashShareLabel.
  ///
  /// In en, this message translates to:
  /// **'Cashbox share · IQD'**
  String get expenseCashShareLabel;

  /// No description provided for @expenseUneditableNote.
  ///
  /// In en, this message translates to:
  /// **'Financial corrections require a verified original posting; data unchanged.'**
  String get expenseUneditableNote;

  /// No description provided for @expenseSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Expense'**
  String get expenseSaveButton;

  /// No description provided for @expenseErrPending.
  ///
  /// In en, this message translates to:
  /// **'Save was not confirmed; re-verify with the same action.'**
  String get expenseErrPending;

  /// No description provided for @expenseErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check date, amount, funding split, and correction reason.'**
  String get expenseErrGeneric;

  /// No description provided for @transferDialogAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer from Daily Cash to Cashbox'**
  String get transferDialogAddTitle;

  /// No description provided for @transferDialogEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Cashbox Deposit'**
  String get transferDialogEditTitle;

  /// No description provided for @transferDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete cashbox transfer?'**
  String get transferDeleteTitle;

  /// No description provided for @transferDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Returns the amount to daily remaining cash. Correction audit trail is preserved.'**
  String get transferDeleteBody;

  /// No description provided for @transferFromDay.
  ///
  /// In en, this message translates to:
  /// **'From day {date}'**
  String transferFromDay(String date);

  /// No description provided for @transferAvailableDaily.
  ///
  /// In en, this message translates to:
  /// **'Available daily remaining cash: {amount}'**
  String transferAvailableDaily(String amount);

  /// No description provided for @transferOneStepNote.
  ///
  /// In en, this message translates to:
  /// **'Adds to the cashbox and deducts from daily remaining cash in one operation.'**
  String get transferOneStepNote;

  /// No description provided for @transferAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Deposit amount · IQD'**
  String get transferAmountLabel;

  /// No description provided for @transferUneditableNote.
  ///
  /// In en, this message translates to:
  /// **'This record has no eligible original posting for correction.'**
  String get transferUneditableNote;

  /// No description provided for @transferDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Deposit'**
  String get transferDeleteButton;

  /// No description provided for @transferConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm Deposit'**
  String get transferConfirmButton;

  /// No description provided for @transferSaveEditButton.
  ///
  /// In en, this message translates to:
  /// **'Save Edit'**
  String get transferSaveEditButton;

  /// No description provided for @transferErrPending.
  ///
  /// In en, this message translates to:
  /// **'Save not confirmed; re-verify the same operation.'**
  String get transferErrPending;

  /// No description provided for @transferErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check available balance and correction reason.'**
  String get transferErrGeneric;

  /// No description provided for @registerRemainingTitle.
  ///
  /// In en, this message translates to:
  /// **'Remaining Cash'**
  String get registerRemainingTitle;

  /// No description provided for @registerBalanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Total Daily Balance'**
  String get registerBalanceTitle;

  /// No description provided for @registerTotalTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses Total'**
  String get registerTotalTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record for {date}'**
  String registerSubtitle(String date);

  /// No description provided for @registerAutomaticLabel.
  ///
  /// In en, this message translates to:
  /// **'Use automatic sum of categories'**
  String get registerAutomaticLabel;

  /// No description provided for @registerRemainingAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining cash · IQD'**
  String get registerRemainingAmountLabel;

  /// No description provided for @registerManualTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual total · IQD'**
  String get registerManualTotalLabel;

  /// No description provided for @registerBalanceAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily total balance · IQD'**
  String get registerBalanceAmountLabel;

  /// No description provided for @registerRemainingHelp.
  ///
  /// In en, this message translates to:
  /// **'Record actual remaining cash after current recorded expenses. Later expense, sale, and transfer updates adjust it automatically.'**
  String get registerRemainingHelp;

  /// No description provided for @registerBalanceHelp.
  ///
  /// In en, this message translates to:
  /// **'The recorded total balance stays fixed after entry and does not alter other accounts.'**
  String get registerBalanceHelp;

  /// No description provided for @registerTotalHelp.
  ///
  /// In en, this message translates to:
  /// **'Manual total stays fixed until changed or switched back to automatic calculation.'**
  String get registerTotalHelp;

  /// No description provided for @registerClearBalanceButton.
  ///
  /// In en, this message translates to:
  /// **'Clear Recorded Balance'**
  String get registerClearBalanceButton;

  /// No description provided for @registerSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Change'**
  String get registerSaveButton;

  /// No description provided for @registerErrPending.
  ///
  /// In en, this message translates to:
  /// **'Save not confirmed; re-verify before making changes.'**
  String get registerErrPending;

  /// No description provided for @registerErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check amount and correction reason, then retry.'**
  String get registerErrGeneric;

  /// No description provided for @registerErrComplete.
  ///
  /// In en, this message translates to:
  /// **'Could not complete save. Your inputs are preserved.'**
  String get registerErrComplete;

  /// No description provided for @dayDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Correct Day Date'**
  String get dayDateTitle;

  /// No description provided for @dayDateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Move a day or date range while preserving the correction trail.'**
  String get dayDateSubtitle;

  /// No description provided for @dayDateFromLabel.
  ///
  /// In en, this message translates to:
  /// **'Original day · YYYY-MM-DD'**
  String get dayDateFromLabel;

  /// No description provided for @dayDateRangeToggle.
  ///
  /// In en, this message translates to:
  /// **'Correct a range of days'**
  String get dayDateRangeToggle;

  /// No description provided for @dayDateRangeEndLabel.
  ///
  /// In en, this message translates to:
  /// **'Range end · YYYY-MM-DD'**
  String get dayDateRangeEndLabel;

  /// No description provided for @dayDateToLabel.
  ///
  /// In en, this message translates to:
  /// **'New start date · YYYY-MM-DD'**
  String get dayDateToLabel;

  /// No description provided for @dayDatePreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Date Move Preview'**
  String get dayDatePreviewTitle;

  /// No description provided for @dayDatePreviewMore.
  ///
  /// In en, this message translates to:
  /// **'And {count} more days in range.'**
  String dayDatePreviewMore(int count);

  /// No description provided for @dayDatePreviewPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose a recorded day and a new conflict-free date to preview.'**
  String get dayDatePreviewPrompt;

  /// No description provided for @dayDateScopeNote.
  ///
  /// In en, this message translates to:
  /// **'Includes the day record, expenses, payments, transfers, and eligible direct movements. Standalone sales and invoices keep their original dates.'**
  String get dayDateScopeNote;

  /// No description provided for @dayDateConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm Date Correction'**
  String get dayDateConfirmButton;

  /// No description provided for @dayDateErrConfirm.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm date correction. Inputs kept; records require valid original postings and conflict-free target dates.'**
  String get dayDateErrConfirm;

  /// No description provided for @dayDateErrInput.
  ///
  /// In en, this message translates to:
  /// **'Check dates and correction reason. Select a recorded day and a conflict-free target date.'**
  String get dayDateErrInput;

  /// No description provided for @cashAdjustmentAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Direct Cashbox Movement'**
  String get cashAdjustmentAddTitle;

  /// No description provided for @cashAdjustmentEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Cashbox Movement'**
  String get cashAdjustmentEditTitle;

  /// No description provided for @cashAdjustmentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Direct deposit or withdrawal with date and note.'**
  String get cashAdjustmentSubtitle;

  /// No description provided for @cashAdjustmentDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete cashbox movement?'**
  String get cashAdjustmentDeleteTitle;

  /// No description provided for @cashAdjustmentDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The deletion reason is recorded and the original movement effect is reversed.'**
  String get cashAdjustmentDeleteBody;

  /// No description provided for @cashAdjustmentDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Movement'**
  String get cashAdjustmentDeleteButton;

  /// No description provided for @cashAdjustmentUnmapped.
  ///
  /// In en, this message translates to:
  /// **'Saving is unavailable until an approved offsetting account is configured for this movement.'**
  String get cashAdjustmentUnmapped;

  /// No description provided for @cashAdjustmentIneligible.
  ///
  /// In en, this message translates to:
  /// **'No eligible original posting exists to correct this movement. Saved details remain view-only.'**
  String get cashAdjustmentIneligible;

  /// No description provided for @cashAdjustmentTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Movement type'**
  String get cashAdjustmentTypeLabel;

  /// No description provided for @cashAdjustmentSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Movement'**
  String get cashAdjustmentSaveButton;

  /// No description provided for @cashAdjustmentReverifyButton.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Movement'**
  String get cashAdjustmentReverifyButton;

  /// No description provided for @cashAdjustmentErrPending.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm save. Re-verify the same movement before retrying.'**
  String get cashAdjustmentErrPending;

  /// No description provided for @cashAdjustmentErrFailed.
  ///
  /// In en, this message translates to:
  /// **'Movement not saved. Check inputs and eligibility, then retry.'**
  String get cashAdjustmentErrFailed;

  /// No description provided for @cashAdjustmentErrPrepare.
  ///
  /// In en, this message translates to:
  /// **'Could not prepare movement. Verify date, amount, and correction reason.'**
  String get cashAdjustmentErrPrepare;

  /// No description provided for @chickenDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Chicken Count'**
  String get chickenDialogTitle;

  /// No description provided for @chickenDialogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Counts for {date}'**
  String chickenDialogSubtitle(String date);

  /// No description provided for @chickenUsedLabel.
  ///
  /// In en, this message translates to:
  /// **'Chickens used'**
  String get chickenUsedLabel;

  /// No description provided for @chickenLeftLabel.
  ///
  /// In en, this message translates to:
  /// **'Chickens remaining'**
  String get chickenLeftLabel;

  /// No description provided for @chickenNote.
  ///
  /// In en, this message translates to:
  /// **'Counts are for operational tracking only and do not enter financial expense totals.'**
  String get chickenNote;

  /// No description provided for @chickenVerifySaveButton.
  ///
  /// In en, this message translates to:
  /// **'Verify Save'**
  String get chickenVerifySaveButton;

  /// No description provided for @chickenErrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Save is currently unavailable. Finish pending actions or refresh accounts first.'**
  String get chickenErrUnavailable;

  /// No description provided for @chickenErrPending.
  ///
  /// In en, this message translates to:
  /// **'Save not confirmed. Reload to verify before editing.'**
  String get chickenErrPending;

  /// No description provided for @chickenErrFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check counts or reopen after refreshing accounts.'**
  String get chickenErrFailed;

  /// No description provided for @statementTitle.
  ///
  /// In en, this message translates to:
  /// **'Account Statement'**
  String get statementTitle;

  /// No description provided for @statementSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review paid expenses over a period, filtering by category and funding source.'**
  String get statementSubtitle;

  /// No description provided for @statementFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter Statement'**
  String get statementFilterTitle;

  /// No description provided for @statementFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Categories are ranked from highest to lowest spending under your filters.'**
  String get statementFilterHint;

  /// No description provided for @statementCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get statementCategoryLabel;

  /// No description provided for @statementAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get statementAllCategories;

  /// No description provided for @statementFundingLabel.
  ///
  /// In en, this message translates to:
  /// **'Funding source'**
  String get statementFundingLabel;

  /// No description provided for @statementFundingDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily Register'**
  String get statementFundingDaily;

  /// No description provided for @statementFundingCash.
  ///
  /// In en, this message translates to:
  /// **'Cashbox'**
  String get statementFundingCash;

  /// No description provided for @statementTotalFiltered.
  ///
  /// In en, this message translates to:
  /// **'Filtered Total'**
  String get statementTotalFiltered;

  /// No description provided for @statementDailyShare.
  ///
  /// In en, this message translates to:
  /// **'Daily Share'**
  String get statementDailyShare;

  /// No description provided for @statementCashShare.
  ///
  /// In en, this message translates to:
  /// **'Cashbox Share'**
  String get statementCashShare;

  /// No description provided for @statementItemCount.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get statementItemCount;

  /// No description provided for @statementActiveRange.
  ///
  /// In en, this message translates to:
  /// **'Displayed period: {from} — {to} · Changes apply after clicking Apply Filter'**
  String statementActiveRange(String from, String to);

  /// No description provided for @statementRangeStart.
  ///
  /// In en, this message translates to:
  /// **'Beginning of records'**
  String get statementRangeStart;

  /// No description provided for @statementRangeEnd.
  ///
  /// In en, this message translates to:
  /// **'End of records'**
  String get statementRangeEnd;

  /// No description provided for @statementTopCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Top Spending by Category'**
  String get statementTopCategoriesTitle;

  /// No description provided for @statementNoExpensesInRange.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded in this period.'**
  String get statementNoExpensesInRange;

  /// No description provided for @statementMovementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Movement Details'**
  String get statementMovementsTitle;

  /// No description provided for @statementNoExpensesInView.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded in this view.'**
  String get statementNoExpensesInView;

  /// No description provided for @statementExpenseDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Expense Details'**
  String get statementExpenseDetailTitle;

  /// No description provided for @statementOriginalAmount.
  ///
  /// In en, this message translates to:
  /// **'Original amount: {amount} IQD'**
  String statementOriginalAmount(String amount);

  /// No description provided for @statementFundingSplit.
  ///
  /// In en, this message translates to:
  /// **'Funding split: {daily} daily · {cash} cashbox'**
  String statementFundingSplit(String daily, String cash);

  /// No description provided for @statementInvalidPeriod.
  ///
  /// In en, this message translates to:
  /// **'Choose a valid period for the report.'**
  String get statementInvalidPeriod;

  /// No description provided for @dayReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Day Review'**
  String get dayReviewTitle;

  /// No description provided for @dayReviewIntro.
  ///
  /// In en, this message translates to:
  /// **'Quick read-only review of this day without closing or altering accounts. Checkmarks are local to this window.'**
  String get dayReviewIntro;

  /// No description provided for @dayReviewCheckExpenses.
  ///
  /// In en, this message translates to:
  /// **'Reviewed sales and expenses'**
  String get dayReviewCheckExpenses;

  /// No description provided for @dayReviewNetSales.
  ///
  /// In en, this message translates to:
  /// **'Net Sales Movement'**
  String get dayReviewNetSales;

  /// No description provided for @dayReviewReturnsOnDay.
  ///
  /// In en, this message translates to:
  /// **'Returns on This Day'**
  String get dayReviewReturnsOnDay;

  /// No description provided for @dayReviewDailySpent.
  ///
  /// In en, this message translates to:
  /// **'Daily Register Spent'**
  String get dayReviewDailySpent;

  /// No description provided for @dayReviewCashSpent.
  ///
  /// In en, this message translates to:
  /// **'Cashbox Spent'**
  String get dayReviewCashSpent;

  /// No description provided for @dayReviewNotNetProfitNote.
  ///
  /// In en, this message translates to:
  /// **'These are cash-flow figures, not net profit.'**
  String get dayReviewNotNetProfitNote;

  /// No description provided for @dayReviewCheckRemaining.
  ///
  /// In en, this message translates to:
  /// **'Counted actual remaining cash'**
  String get dayReviewCheckRemaining;

  /// No description provided for @dayReviewRemainingUnrecorded.
  ///
  /// In en, this message translates to:
  /// **'Remaining cash not recorded yet'**
  String get dayReviewRemainingUnrecorded;

  /// No description provided for @dayReviewRemainingRecorded.
  ///
  /// In en, this message translates to:
  /// **'{amount} recorded. Do not double-count sales into the physical count.'**
  String dayReviewRemainingRecorded(String amount);

  /// No description provided for @dayReviewRecordRemainingButton.
  ///
  /// In en, this message translates to:
  /// **'Record Remaining & Preview Total'**
  String get dayReviewRecordRemainingButton;

  /// No description provided for @dayReviewTransferOptional.
  ///
  /// In en, this message translates to:
  /// **'Transfer to Cashbox · Optional'**
  String get dayReviewTransferOptional;

  /// No description provided for @dayReviewTransferHint.
  ///
  /// In en, this message translates to:
  /// **'Deducts from daily register and adds to cashbox once.'**
  String get dayReviewTransferHint;

  /// No description provided for @dayReviewKeepReport.
  ///
  /// In en, this message translates to:
  /// **'Keep a Copy'**
  String get dayReviewKeepReport;

  /// No description provided for @dayReviewExportDailyPdf.
  ///
  /// In en, this message translates to:
  /// **'Export Daily Expenses PDF'**
  String get dayReviewExportDailyPdf;

  /// No description provided for @reportPrepareFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not prepare report on this device. Saved data is unchanged.'**
  String get reportPrepareFailed;

  /// No description provided for @reportGenerateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not generate report. Try again.'**
  String get reportGenerateFailed;

  /// No description provided for @reportDelivered.
  ///
  /// In en, this message translates to:
  /// **'File handed off to system.'**
  String get reportDelivered;

  /// No description provided for @reportCancelled.
  ///
  /// In en, this message translates to:
  /// **'Action cancelled.'**
  String get reportCancelled;

  /// No description provided for @reportActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm action. Saved report is unchanged.'**
  String get reportActionFailed;

  /// No description provided for @reportNoRows.
  ///
  /// In en, this message translates to:
  /// **'No records in this view.'**
  String get reportNoRows;

  /// No description provided for @pdfViewerNoPage.
  ///
  /// In en, this message translates to:
  /// **'No page exists at this number.'**
  String get pdfViewerNoPage;

  /// No description provided for @pdfViewerLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open report page. Try again.'**
  String get pdfViewerLoadFailed;

  /// No description provided for @pdfViewerPageNumber.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String pdfViewerPageNumber(int page);

  /// No description provided for @partiesBreadcrumb.
  ///
  /// In en, this message translates to:
  /// **'Suppliers / {section}'**
  String partiesBreadcrumb(String section);

  /// No description provided for @partiesNoAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved accounts'**
  String get partiesNoAccountsTitle;

  /// No description provided for @partiesNoAccountsMessage.
  ///
  /// In en, this message translates to:
  /// **'Open accounts to view suppliers and purchases.'**
  String get partiesNoAccountsMessage;

  /// No description provided for @partiesAddMaterialButton.
  ///
  /// In en, this message translates to:
  /// **'Add Material'**
  String get partiesAddMaterialButton;

  /// No description provided for @partiesRecordPaymentButton.
  ///
  /// In en, this message translates to:
  /// **'Record Payment'**
  String get partiesRecordPaymentButton;

  /// No description provided for @partiesAddInvoiceButton.
  ///
  /// In en, this message translates to:
  /// **'Add Invoice'**
  String get partiesAddInvoiceButton;

  /// No description provided for @partiesAddSupplierButton.
  ///
  /// In en, this message translates to:
  /// **'Add Supplier'**
  String get partiesAddSupplierButton;

  /// No description provided for @partiesReverifyLastOp.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Previous Operation'**
  String get partiesReverifyLastOp;

  /// No description provided for @partiesSearchMaterials.
  ///
  /// In en, this message translates to:
  /// **'Search materials'**
  String get partiesSearchMaterials;

  /// No description provided for @partiesSearchSupplierOrNote.
  ///
  /// In en, this message translates to:
  /// **'Search supplier or note'**
  String get partiesSearchSupplierOrNote;

  /// No description provided for @partiesMaterialSortingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Material sorting is currently unavailable.'**
  String get partiesMaterialSortingUnavailable;

  /// No description provided for @partiesMaterialFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Material in invoices'**
  String get partiesMaterialFilterLabel;

  /// No description provided for @partiesAllMaterials.
  ///
  /// In en, this message translates to:
  /// **'All Materials'**
  String get partiesAllMaterials;

  /// No description provided for @partiesSupplierFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Supplier in invoices'**
  String get partiesSupplierFilterLabel;

  /// No description provided for @partiesAllSuppliers.
  ///
  /// In en, this message translates to:
  /// **'All Suppliers'**
  String get partiesAllSuppliers;

  /// No description provided for @partiesInvalidDates.
  ///
  /// In en, this message translates to:
  /// **'Check the entered dates.'**
  String get partiesInvalidDates;

  /// No description provided for @partiesShowArchived.
  ///
  /// In en, this message translates to:
  /// **'Show disabled'**
  String get partiesShowArchived;

  /// No description provided for @partiesMaterialRateLine.
  ///
  /// In en, this message translates to:
  /// **'{unit} · Carton {carton} / Piece {piece} IQD{archived}'**
  String partiesMaterialRateLine(
    String unit,
    String carton,
    String piece,
    String archived,
  );

  /// No description provided for @partiesArchivedSuffix.
  ///
  /// In en, this message translates to:
  /// **' · Disabled'**
  String get partiesArchivedSuffix;

  /// No description provided for @partiesEditMaterial.
  ///
  /// In en, this message translates to:
  /// **'Edit Material'**
  String get partiesEditMaterial;

  /// No description provided for @partiesNoMaterialsTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved materials'**
  String get partiesNoMaterialsTitle;

  /// No description provided for @partiesNoMaterialsMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a shared material with default prices to reuse across suppliers.'**
  String get partiesNoMaterialsMessage;

  /// No description provided for @partiesNoSuppliersTitle.
  ///
  /// In en, this message translates to:
  /// **'No suppliers yet'**
  String get partiesNoSuppliersTitle;

  /// No description provided for @partiesNoSuppliersMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a supplier to start recording purchase invoices.'**
  String get partiesNoSuppliersMessage;

  /// No description provided for @partiesChooseSupplier.
  ///
  /// In en, this message translates to:
  /// **'Select supplier'**
  String get partiesChooseSupplier;

  /// No description provided for @partiesCurrentBalanceOwed.
  ///
  /// In en, this message translates to:
  /// **'Current balance owed: {amount} IQD'**
  String partiesCurrentBalanceOwed(String amount);

  /// No description provided for @partiesEditSupplier.
  ///
  /// In en, this message translates to:
  /// **'Edit Supplier'**
  String get partiesEditSupplier;

  /// No description provided for @partiesNewInvoice.
  ///
  /// In en, this message translates to:
  /// **'New Invoice'**
  String get partiesNewInvoice;

  /// No description provided for @partiesTabInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get partiesTabInvoices;

  /// No description provided for @partiesTabDebts.
  ///
  /// In en, this message translates to:
  /// **'Debts'**
  String get partiesTabDebts;

  /// No description provided for @partiesTabMaterials.
  ///
  /// In en, this message translates to:
  /// **'Shared Materials'**
  String get partiesTabMaterials;

  /// No description provided for @partiesTabLedger.
  ///
  /// In en, this message translates to:
  /// **'Statement'**
  String get partiesTabLedger;

  /// No description provided for @partiesLedgerSortingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sorted supplier statement is unavailable right now. Your data is safe.'**
  String get partiesLedgerSortingUnavailable;

  /// No description provided for @partiesLedgerRowBalances.
  ///
  /// In en, this message translates to:
  /// **'Prior balance {before} · Balance {balance}'**
  String partiesLedgerRowBalances(String before, String balance);

  /// No description provided for @partiesReverifyOpening.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Opening Debt Change'**
  String get partiesReverifyOpening;

  /// No description provided for @partiesOpeningAdjustmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Opening Debt Adjustments'**
  String get partiesOpeningAdjustmentsTitle;

  /// No description provided for @partiesOpeningAdjustmentRange.
  ///
  /// In en, this message translates to:
  /// **'From {before} to {after} IQD'**
  String partiesOpeningAdjustmentRange(String before, String after);

  /// No description provided for @partiesOpeningHistoryError.
  ///
  /// In en, this message translates to:
  /// **'Could not verify opening debt history. Current records remain saved.'**
  String get partiesOpeningHistoryError;

  /// No description provided for @partiesDebtsSortingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Debt sorting is unavailable right now. Your data is safe.'**
  String get partiesDebtsSortingUnavailable;

  /// No description provided for @partiesAdditionalDebtMappingNote.
  ///
  /// In en, this message translates to:
  /// **'Saving additional debts requires an approved offsetting account. Current records remain saved.'**
  String get partiesAdditionalDebtMappingNote;

  /// No description provided for @partiesAddDebtButton.
  ///
  /// In en, this message translates to:
  /// **'Add Debt'**
  String get partiesAddDebtButton;

  /// No description provided for @partiesReverifyDebtButton.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Previous Debt'**
  String get partiesReverifyDebtButton;

  /// No description provided for @partiesEditDebtButton.
  ///
  /// In en, this message translates to:
  /// **'Edit Debt'**
  String get partiesEditDebtButton;

  /// No description provided for @partiesDeleteDebtButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Debt'**
  String get partiesDeleteDebtButton;

  /// No description provided for @partiesDebtVerified.
  ///
  /// In en, this message translates to:
  /// **'Debt save confirmed.'**
  String get partiesDebtVerified;

  /// No description provided for @partiesDebtRetryPrompt.
  ///
  /// In en, this message translates to:
  /// **'Could not verify; retry the same operation.'**
  String get partiesDebtRetryPrompt;

  /// No description provided for @partiesDebtDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Debt'**
  String get partiesDebtDeleteTitle;

  /// No description provided for @partiesDebtAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Debt'**
  String get partiesDebtAddTitle;

  /// No description provided for @partiesDebtEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Debt'**
  String get partiesDebtEditTitle;

  /// No description provided for @partiesDebtDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete Debt'**
  String get partiesDebtDeleteConfirm;

  /// No description provided for @partiesDebtSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Debt'**
  String get partiesDebtSaveButton;

  /// No description provided for @partiesDebtUnmappedPreview.
  ///
  /// In en, this message translates to:
  /// **'Saving is unavailable until an offsetting debt account is approved. This preview makes no changes.'**
  String get partiesDebtUnmappedPreview;

  /// No description provided for @partiesDebtDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Debt date'**
  String get partiesDebtDateLabel;

  /// No description provided for @partiesDebtAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Debt amount'**
  String get partiesDebtAmountLabel;

  /// No description provided for @partiesDebtNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Debt note'**
  String get partiesDebtNoteLabel;

  /// No description provided for @partiesInvoicesSortingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Purchase invoice sorting is unavailable right now. Your data is safe.'**
  String get partiesInvoicesSortingUnavailable;

  /// No description provided for @partiesNoInvoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'No invoices'**
  String get partiesNoInvoicesTitle;

  /// No description provided for @partiesNoInvoicesMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a supplier invoice or adjust your filters.'**
  String get partiesNoInvoicesMessage;

  /// No description provided for @partiesInvoiceRowSummary.
  ///
  /// In en, this message translates to:
  /// **'{date} · Total {total} · Paid {paid} · Due {due} IQD'**
  String partiesInvoiceRowSummary(
    String date,
    String total,
    String paid,
    String due,
  );

  /// No description provided for @partiesSavedInvoiceLines.
  ///
  /// In en, this message translates to:
  /// **'Saved Invoice Lines'**
  String get partiesSavedInvoiceLines;

  /// No description provided for @partiesInvoiceLineDetail.
  ///
  /// In en, this message translates to:
  /// **'Cartons {cartons} · Unit qty {pieces}\nCarton price {cartonPrice} / Unit price {piecePrice}'**
  String partiesInvoiceLineDetail(
    String cartons,
    String pieces,
    String cartonPrice,
    String piecePrice,
  );

  /// No description provided for @partiesInvoiceDetailsEditButton.
  ///
  /// In en, this message translates to:
  /// **'Details & Edit Invoice'**
  String get partiesInvoiceDetailsEditButton;

  /// No description provided for @partiesDeleteInvoiceButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Invoice'**
  String get partiesDeleteInvoiceButton;

  /// No description provided for @partiesAnalysisSortingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Purchase analysis sorting is unavailable right now. Your data is safe.'**
  String get partiesAnalysisSortingUnavailable;

  /// No description provided for @partiesAnalysisTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Analysis'**
  String get partiesAnalysisTitle;

  /// No description provided for @partiesAnalysisUnitLine.
  ///
  /// In en, this message translates to:
  /// **'{name} · {unit}: {cartons} cartons · {pieces} {unit}'**
  String partiesAnalysisUnitLine(
    String name,
    String unit,
    String cartons,
    String pieces,
  );

  /// No description provided for @partiesAnalysisTotalsLine.
  ///
  /// In en, this message translates to:
  /// **'Total {amount} IQD · {count} invoices'**
  String partiesAnalysisTotalsLine(String amount, int count);

  /// No description provided for @partiesPriceChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Price Changes'**
  String get partiesPriceChangesTitle;

  /// No description provided for @partiesPriorPrices.
  ///
  /// In en, this message translates to:
  /// **'Previous Prices'**
  String get partiesPriorPrices;

  /// No description provided for @partiesNextPrices.
  ///
  /// In en, this message translates to:
  /// **'Next Prices'**
  String get partiesNextPrices;

  /// No description provided for @partiesPriceChangeHint.
  ///
  /// In en, this message translates to:
  /// **'Price changes appear after recording multiple purchases of a material at different prices.'**
  String get partiesPriceChangeHint;

  /// No description provided for @partiesPriceChangeDetail.
  ///
  /// In en, this message translates to:
  /// **'Carton price {cartonPrice} · Piece price {piecePrice}\nChange {cartonDelta} per carton · {pieceDelta} per piece'**
  String partiesPriceChangeDetail(
    String cartonPrice,
    String piecePrice,
    String cartonDelta,
    String pieceDelta,
  );

  /// No description provided for @partiesPaymentsSortingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Payments sorting is unavailable right now. Your data is safe.'**
  String get partiesPaymentsSortingUnavailable;

  /// No description provided for @partiesNoPaymentsTitle.
  ///
  /// In en, this message translates to:
  /// **'No payments'**
  String get partiesNoPaymentsTitle;

  /// No description provided for @partiesNoPaymentsMessage.
  ///
  /// In en, this message translates to:
  /// **'Saved supplier payments appear here.'**
  String get partiesNoPaymentsMessage;

  /// No description provided for @partiesPaymentReceiptPdf.
  ///
  /// In en, this message translates to:
  /// **'Receipt PDF'**
  String get partiesPaymentReceiptPdf;

  /// No description provided for @partiesEditPaymentButton.
  ///
  /// In en, this message translates to:
  /// **'Edit Payment'**
  String get partiesEditPaymentButton;

  /// No description provided for @partiesDeletePaymentButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Payment'**
  String get partiesDeletePaymentButton;

  /// No description provided for @partiesPaymentOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the saved payment; re-verify the source movement.'**
  String get partiesPaymentOpenError;

  /// No description provided for @partiesSupplierAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Supplier'**
  String get partiesSupplierAddTitle;

  /// No description provided for @partiesSupplierEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Supplier'**
  String get partiesSupplierEditTitle;

  /// No description provided for @partiesSupplierNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Supplier name'**
  String get partiesSupplierNameLabel;

  /// No description provided for @partiesPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get partiesPhoneLabel;

  /// No description provided for @partiesExpenseCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Expense category'**
  String get partiesExpenseCategoryLabel;

  /// No description provided for @partiesDisableSupplier.
  ///
  /// In en, this message translates to:
  /// **'Disable supplier in new invoices'**
  String get partiesDisableSupplier;

  /// No description provided for @partiesOpeningDebtLabel.
  ///
  /// In en, this message translates to:
  /// **'Prior debt at registration'**
  String get partiesOpeningDebtLabel;

  /// No description provided for @partiesOpeningReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Opening debt adjustment reason'**
  String get partiesOpeningReasonLabel;

  /// No description provided for @partiesOpeningDebtHint.
  ///
  /// In en, this message translates to:
  /// **'Adjusting opening debt does not change cash or paid expenses. A reason is required.'**
  String get partiesOpeningDebtHint;

  /// No description provided for @partiesOpeningAuditHint.
  ///
  /// In en, this message translates to:
  /// **'Opening balances are corrected with a documented entry and are excluded from quick undo.'**
  String get partiesOpeningAuditHint;

  /// No description provided for @partiesOpeningPathRequired.
  ///
  /// In en, this message translates to:
  /// **'Changing opening debt requires the verified opening-balance flow. This form saves supplier metadata only.'**
  String get partiesOpeningPathRequired;

  /// No description provided for @partiesMaterialAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Shared Material'**
  String get partiesMaterialAddTitle;

  /// No description provided for @partiesMaterialEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Shared Material'**
  String get partiesMaterialEditTitle;

  /// No description provided for @partiesMaterialNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Material name'**
  String get partiesMaterialNameLabel;

  /// No description provided for @partiesMaterialUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit of measure'**
  String get partiesMaterialUnitLabel;

  /// No description provided for @partiesCartonPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Carton price · IQD'**
  String get partiesCartonPriceLabel;

  /// No description provided for @partiesPiecePriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Piece price · IQD'**
  String get partiesPiecePriceLabel;

  /// No description provided for @partiesDisableMaterial.
  ///
  /// In en, this message translates to:
  /// **'Disable material in new invoices'**
  String get partiesDisableMaterial;

  /// No description provided for @partiesMaterialDefaultPriceHint.
  ///
  /// In en, this message translates to:
  /// **'Updating default prices never changes saved invoices; each invoice retains the prices recorded at entry.'**
  String get partiesMaterialDefaultPriceHint;

  /// No description provided for @partiesInvoiceNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New Invoice'**
  String get partiesInvoiceNewTitle;

  /// No description provided for @partiesInvoiceEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice Details & Edit'**
  String get partiesInvoiceEditTitle;

  /// No description provided for @partiesInvoiceSaveWithPay.
  ///
  /// In en, this message translates to:
  /// **'Save Invoice & Payment'**
  String get partiesInvoiceSaveWithPay;

  /// No description provided for @partiesInvoiceSave.
  ///
  /// In en, this message translates to:
  /// **'Save Invoice'**
  String get partiesInvoiceSave;

  /// No description provided for @partiesSupplierLabel.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get partiesSupplierLabel;

  /// No description provided for @partiesInvoiceNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice number'**
  String get partiesInvoiceNumberLabel;

  /// No description provided for @partiesInvoiceDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice date'**
  String get partiesInvoiceDateLabel;

  /// No description provided for @partiesInvoiceLinesTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice Materials'**
  String get partiesInvoiceLinesTitle;

  /// No description provided for @partiesSavedMaterialLabel.
  ///
  /// In en, this message translates to:
  /// **'Saved material'**
  String get partiesSavedMaterialLabel;

  /// No description provided for @partiesQtyPiecesLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity (pieces)'**
  String get partiesQtyPiecesLabel;

  /// No description provided for @partiesCartonSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Carton / Unit of Measure'**
  String get partiesCartonSectionTitle;

  /// No description provided for @partiesQtyCartonsLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity (cartons)'**
  String get partiesQtyCartonsLabel;

  /// No description provided for @partiesLineTotal.
  ///
  /// In en, this message translates to:
  /// **'Line total: {total}'**
  String partiesLineTotal(String total);

  /// No description provided for @partiesRemoveLineButton.
  ///
  /// In en, this message translates to:
  /// **'Remove Material'**
  String get partiesRemoveLineButton;

  /// No description provided for @partiesAddLineButton.
  ///
  /// In en, this message translates to:
  /// **'Add Material'**
  String get partiesAddLineButton;

  /// No description provided for @partiesFractionHint.
  ///
  /// In en, this message translates to:
  /// **'Quantities accept up to 3 decimals; line totals round to the nearest dinar.'**
  String get partiesFractionHint;

  /// No description provided for @partiesInvoiceTotal.
  ///
  /// In en, this message translates to:
  /// **'Invoice total: {amount} IQD'**
  String partiesInvoiceTotal(String amount);

  /// No description provided for @partiesPayNowLabel.
  ///
  /// In en, this message translates to:
  /// **'Pay now · 0 if credit'**
  String get partiesPayNowLabel;

  /// No description provided for @partiesPaymentSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment source'**
  String get partiesPaymentSourceLabel;

  /// No description provided for @partiesSourceDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get partiesSourceDaily;

  /// No description provided for @partiesSourceCash.
  ///
  /// In en, this message translates to:
  /// **'Cashbox'**
  String get partiesSourceCash;

  /// No description provided for @partiesSourceShared.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get partiesSourceShared;

  /// No description provided for @partiesFromDailyLabel.
  ///
  /// In en, this message translates to:
  /// **'From Daily'**
  String get partiesFromDailyLabel;

  /// No description provided for @partiesFromCashLabel.
  ///
  /// In en, this message translates to:
  /// **'From Cashbox'**
  String get partiesFromCashLabel;

  /// No description provided for @partiesEditPaymentsElsewhereNote.
  ///
  /// In en, this message translates to:
  /// **'Recorded payments are edited from Account Statement or Payments.'**
  String get partiesEditPaymentsElsewhereNote;

  /// No description provided for @partiesPostingUnavailableNote.
  ///
  /// In en, this message translates to:
  /// **'Financial saving is currently unavailable; saved records remain unchanged.'**
  String get partiesPostingUnavailableNote;

  /// No description provided for @partiesPaymentNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Record Payment'**
  String get partiesPaymentNewTitle;

  /// No description provided for @partiesPaymentEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Payment'**
  String get partiesPaymentEditTitle;

  /// No description provided for @partiesPaymentSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Payment'**
  String get partiesPaymentSaveButton;

  /// No description provided for @partiesInvoiceOrDebtLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice / Debt'**
  String get partiesInvoiceOrDebtLabel;

  /// No description provided for @partiesDebtOption.
  ///
  /// In en, this message translates to:
  /// **'General Debt'**
  String get partiesDebtOption;

  /// No description provided for @partiesPaymentAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment amount'**
  String get partiesPaymentAmountLabel;

  /// No description provided for @partiesPaymentDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment date'**
  String get partiesPaymentDateLabel;

  /// No description provided for @partiesPaymentCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Expense category on payment'**
  String get partiesPaymentCategoryLabel;

  /// No description provided for @partiesPaymentLockedNote.
  ///
  /// In en, this message translates to:
  /// **'Financial saving is currently unavailable; the saved payment remains unchanged.'**
  String get partiesPaymentLockedNote;

  /// No description provided for @partiesPaymentAllocationExisting.
  ///
  /// In en, this message translates to:
  /// **'\nTo invoice: {invoiceAmount} IQD · To debt: {debtAmount} IQD'**
  String partiesPaymentAllocationExisting(
    String invoiceAmount,
    String debtAmount,
  );

  /// No description provided for @partiesPaymentAllocationInvalid.
  ///
  /// In en, this message translates to:
  /// **'\nEnter a valid amount and funding source within available limits.'**
  String get partiesPaymentAllocationInvalid;

  /// No description provided for @partiesPaymentAvailability.
  ///
  /// In en, this message translates to:
  /// **'Remaining on invoice: {due} IQD · Available debt: {debt} IQD\nMaximum payable: {max} IQD{allocation}'**
  String partiesPaymentAvailability(
    String due,
    String debt,
    String max,
    String allocation,
  );

  /// No description provided for @partiesPaymentEnterDatePrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid date to see available payable amounts.'**
  String get partiesPaymentEnterDatePrompt;

  /// No description provided for @partiesDeleteInvoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Invoice'**
  String get partiesDeleteInvoiceTitle;

  /// No description provided for @partiesDeletePaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Payment'**
  String get partiesDeletePaymentTitle;

  /// No description provided for @partiesDeleteInvoiceBlockedNote.
  ///
  /// In en, this message translates to:
  /// **'Cannot delete an invoice with linked payments; delete or edit its payments first.'**
  String get partiesDeleteInvoiceBlockedNote;

  /// No description provided for @partiesDeletePaymentEffectNote.
  ///
  /// In en, this message translates to:
  /// **'Deleting returns the payment amount to its funding source and preserves the correction trail.'**
  String get partiesDeletePaymentEffectNote;

  /// No description provided for @partiesErrUnmappedGap.
  ///
  /// In en, this message translates to:
  /// **'The offsetting debt account is not approved yet; accounts unchanged.'**
  String get partiesErrUnmappedGap;

  /// No description provided for @partiesErrOpeningUnderfunds.
  ///
  /// In en, this message translates to:
  /// **'Adjusted opening debt does not cover recorded payments; accounts unchanged.'**
  String get partiesErrOpeningUnderfunds;

  /// No description provided for @partiesErrUnmappedOpeningEquity.
  ///
  /// In en, this message translates to:
  /// **'The opening balance equity account is not approved yet; accounts unchanged.'**
  String get partiesErrUnmappedOpeningEquity;

  /// No description provided for @partiesErrInvalidOpeningHistory.
  ///
  /// In en, this message translates to:
  /// **'Could not verify opening debt history. Current records remain saved.'**
  String get partiesErrInvalidOpeningHistory;

  /// No description provided for @partiesErrCrossCutover.
  ///
  /// In en, this message translates to:
  /// **'This older record has no verified original posting; correction is unavailable.'**
  String get partiesErrCrossCutover;

  /// No description provided for @reportFactHeaderItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get reportFactHeaderItem;

  /// No description provided for @reportFactHeaderValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get reportFactHeaderValue;

  /// No description provided for @reportFundingDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily Register'**
  String get reportFundingDaily;

  /// No description provided for @reportFundingCash.
  ///
  /// In en, this message translates to:
  /// **'Cashbox'**
  String get reportFundingCash;

  /// No description provided for @reportFundingShared.
  ///
  /// In en, this message translates to:
  /// **'Split · Daily {daily} · Cashbox {cash}'**
  String reportFundingShared(String daily, String cash);

  /// No description provided for @reportDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Expense Report'**
  String get reportDailyTitle;

  /// No description provided for @reportDailyTotalExpenses.
  ///
  /// In en, this message translates to:
  /// **'Total expenses'**
  String get reportDailyTotalExpenses;

  /// No description provided for @reportDailyRecordedBalance.
  ///
  /// In en, this message translates to:
  /// **'Recorded total balance'**
  String get reportDailyRecordedBalance;

  /// No description provided for @reportDailyRemainingCash.
  ///
  /// In en, this message translates to:
  /// **'Remaining cash from daily'**
  String get reportDailyRemainingCash;

  /// No description provided for @reportDailyFromDaily.
  ///
  /// In en, this message translates to:
  /// **'From daily register'**
  String get reportDailyFromDaily;

  /// No description provided for @reportDailyTransferredToCashbox.
  ///
  /// In en, this message translates to:
  /// **'Deposited from daily to cashbox'**
  String get reportDailyTransferredToCashbox;

  /// No description provided for @reportDailyChickenUsed.
  ///
  /// In en, this message translates to:
  /// **'Chickens used'**
  String get reportDailyChickenUsed;

  /// No description provided for @reportDailyChickenLeft.
  ///
  /// In en, this message translates to:
  /// **'Chickens remaining'**
  String get reportDailyChickenLeft;

  /// No description provided for @reportDailyExpensesSection.
  ///
  /// In en, this message translates to:
  /// **'Daily Register Expenses'**
  String get reportDailyExpensesSection;

  /// No description provided for @reportDailyCashExpensesSection.
  ///
  /// In en, this message translates to:
  /// **'Cashbox Expenses'**
  String get reportDailyCashExpensesSection;

  /// No description provided for @reportDailyCashMovementsSection.
  ///
  /// In en, this message translates to:
  /// **'Cashbox Movements for Day'**
  String get reportDailyCashMovementsSection;

  /// No description provided for @reportDailyClosingCashbox.
  ///
  /// In en, this message translates to:
  /// **'Cashbox balance at end of day'**
  String get reportDailyClosingCashbox;

  /// No description provided for @reportDailyColCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get reportDailyColCategory;

  /// No description provided for @reportDailyColAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount · IQD'**
  String get reportDailyColAmount;

  /// No description provided for @reportDailyColSource.
  ///
  /// In en, this message translates to:
  /// **'Funding Source'**
  String get reportDailyColSource;

  /// No description provided for @reportDailyColNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get reportDailyColNotes;

  /// No description provided for @reportDailyColTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get reportDailyColTotal;

  /// No description provided for @reportDailyColMovement.
  ///
  /// In en, this message translates to:
  /// **'Movement'**
  String get reportDailyColMovement;

  /// No description provided for @reportDailyColDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get reportDailyColDetails;

  /// No description provided for @reportInvoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number}'**
  String reportInvoiceTitle(String number);

  /// No description provided for @reportInvoiceSupplier.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get reportInvoiceSupplier;

  /// No description provided for @reportInvoicePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get reportInvoicePhone;

  /// No description provided for @reportInvoiceTotal.
  ///
  /// In en, this message translates to:
  /// **'Invoice total'**
  String get reportInvoiceTotal;

  /// No description provided for @reportInvoicePaid.
  ///
  /// In en, this message translates to:
  /// **'Paid toward invoice'**
  String get reportInvoicePaid;

  /// No description provided for @reportInvoiceDue.
  ///
  /// In en, this message translates to:
  /// **'Remaining due'**
  String get reportInvoiceDue;

  /// No description provided for @reportInvoiceLinesSection.
  ///
  /// In en, this message translates to:
  /// **'Invoice Materials'**
  String get reportInvoiceLinesSection;

  /// No description provided for @reportInvoiceColMaterial.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get reportInvoiceColMaterial;

  /// No description provided for @reportInvoiceColUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get reportInvoiceColUnit;

  /// No description provided for @reportInvoiceColQtyCartonPiece.
  ///
  /// In en, this message translates to:
  /// **'Qty · Carton / Piece'**
  String get reportInvoiceColQtyCartonPiece;

  /// No description provided for @reportInvoiceColPriceCartonPiece.
  ///
  /// In en, this message translates to:
  /// **'Price · Carton / Piece'**
  String get reportInvoiceColPriceCartonPiece;

  /// No description provided for @reportInvoiceColTotal.
  ///
  /// In en, this message translates to:
  /// **'Total · IQD'**
  String get reportInvoiceColTotal;

  /// No description provided for @reportInvoicePaymentsSection.
  ///
  /// In en, this message translates to:
  /// **'Payments for This Invoice'**
  String get reportInvoicePaymentsSection;

  /// No description provided for @reportInvoiceColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get reportInvoiceColDate;

  /// No description provided for @reportInvoiceColPaidAmount.
  ///
  /// In en, this message translates to:
  /// **'Paid · IQD'**
  String get reportInvoiceColPaidAmount;

  /// No description provided for @reportInvoiceColForInvoice.
  ///
  /// In en, this message translates to:
  /// **'For Invoice'**
  String get reportInvoiceColForInvoice;

  /// No description provided for @reportInvoiceColForDebt.
  ///
  /// In en, this message translates to:
  /// **'For Debt'**
  String get reportInvoiceColForDebt;

  /// No description provided for @reportInvoiceColSourceNotes.
  ///
  /// In en, this message translates to:
  /// **'Source / Notes'**
  String get reportInvoiceColSourceNotes;

  /// No description provided for @reportInvoiceNotes.
  ///
  /// In en, this message translates to:
  /// **'Invoice notes'**
  String get reportInvoiceNotes;

  /// No description provided for @reportInvoiceBalanceBefore.
  ///
  /// In en, this message translates to:
  /// **'Balance before this invoice'**
  String get reportInvoiceBalanceBefore;

  /// No description provided for @reportInvoiceDebtAtExport.
  ///
  /// In en, this message translates to:
  /// **'Remaining debt at export'**
  String get reportInvoiceDebtAtExport;

  /// No description provided for @reportInvoiceTotalBalanceAtExport.
  ///
  /// In en, this message translates to:
  /// **'Total balance owed at export'**
  String get reportInvoiceTotalBalanceAtExport;

  /// No description provided for @reportSaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Sale Receipt {number}'**
  String reportSaleTitle(String number);

  /// No description provided for @reportSaleOrderType.
  ///
  /// In en, this message translates to:
  /// **'Order type'**
  String get reportSaleOrderType;

  /// No description provided for @reportSaleStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get reportSaleStatus;

  /// No description provided for @reportSaleStatusVoid.
  ///
  /// In en, this message translates to:
  /// **'Voided'**
  String get reportSaleStatusVoid;

  /// No description provided for @reportSaleStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get reportSaleStatusCompleted;

  /// No description provided for @reportSaleVoidReason.
  ///
  /// In en, this message translates to:
  /// **'Void reason'**
  String get reportSaleVoidReason;

  /// No description provided for @reportSaleNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get reportSaleNote;

  /// No description provided for @reportSaleItemsSection.
  ///
  /// In en, this message translates to:
  /// **'Sale Items'**
  String get reportSaleItemsSection;

  /// No description provided for @reportSaleColItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get reportSaleColItem;

  /// No description provided for @reportSaleColUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get reportSaleColUnit;

  /// No description provided for @reportSaleColQty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get reportSaleColQty;

  /// No description provided for @reportSaleColPrice.
  ///
  /// In en, this message translates to:
  /// **'Price · IQD'**
  String get reportSaleColPrice;

  /// No description provided for @reportSaleColTotal.
  ///
  /// In en, this message translates to:
  /// **'Total · IQD'**
  String get reportSaleColTotal;

  /// No description provided for @reportSaleSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal before discount'**
  String get reportSaleSubtotal;

  /// No description provided for @reportSaleDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get reportSaleDiscount;

  /// No description provided for @reportSaleTotal.
  ///
  /// In en, this message translates to:
  /// **'Net sale total'**
  String get reportSaleTotal;

  /// No description provided for @reportSaleCashReceived.
  ///
  /// In en, this message translates to:
  /// **'Cash received'**
  String get reportSaleCashReceived;

  /// No description provided for @reportSaleChange.
  ///
  /// In en, this message translates to:
  /// **'Change to customer'**
  String get reportSaleChange;

  /// No description provided for @reportSaleReturnsSection.
  ///
  /// In en, this message translates to:
  /// **'Recorded Returns'**
  String get reportSaleReturnsSection;

  /// No description provided for @reportSaleColReturnDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get reportSaleColReturnDate;

  /// No description provided for @reportSaleColReturnReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reportSaleColReturnReason;

  /// No description provided for @reportSaleColReturnAmount.
  ///
  /// In en, this message translates to:
  /// **'Returned · IQD'**
  String get reportSaleColReturnAmount;

  /// No description provided for @reportSaleRemainingAfterReturns.
  ///
  /// In en, this message translates to:
  /// **'Remaining after returns'**
  String get reportSaleRemainingAfterReturns;

  /// No description provided for @reportSalesSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales Summary'**
  String get reportSalesSummaryTitle;

  /// No description provided for @reportSalesSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get reportSalesSearch;

  /// No description provided for @reportSalesAfterDiscount.
  ///
  /// In en, this message translates to:
  /// **'Sales after discount'**
  String get reportSalesAfterDiscount;

  /// No description provided for @reportSalesPeriodReturns.
  ///
  /// In en, this message translates to:
  /// **'Returns in period'**
  String get reportSalesPeriodReturns;

  /// No description provided for @reportSalesNetCollectionNote.
  ///
  /// In en, this message translates to:
  /// **'Net collection, not net profit'**
  String get reportSalesNetCollectionNote;

  /// No description provided for @reportSalesTableTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get reportSalesTableTitle;

  /// No description provided for @reportSalesColInvoice.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get reportSalesColInvoice;

  /// No description provided for @reportSalesColDateTime.
  ///
  /// In en, this message translates to:
  /// **'Date / Time'**
  String get reportSalesColDateTime;

  /// No description provided for @reportSalesColOrderType.
  ///
  /// In en, this message translates to:
  /// **'Order Type'**
  String get reportSalesColOrderType;

  /// No description provided for @reportSalesColStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get reportSalesColStatus;

  /// No description provided for @reportSalesColTotal.
  ///
  /// In en, this message translates to:
  /// **'Total · IQD'**
  String get reportSalesColTotal;

  /// No description provided for @reportSalesReturnsTableTitle.
  ///
  /// In en, this message translates to:
  /// **'Returns in Period'**
  String get reportSalesReturnsTableTitle;

  /// No description provided for @reportStatementTitle.
  ///
  /// In en, this message translates to:
  /// **'Expense Statement'**
  String get reportStatementTitle;

  /// No description provided for @reportStatementSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get reportStatementSource;

  /// No description provided for @reportStatementRowsTitle.
  ///
  /// In en, this message translates to:
  /// **'Paid Expenses'**
  String get reportStatementRowsTitle;

  /// No description provided for @reportStatementColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get reportStatementColDate;

  /// No description provided for @reportStatementColCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get reportStatementColCategory;

  /// No description provided for @reportStatementColAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount · IQD'**
  String get reportStatementColAmount;

  /// No description provided for @reportStatementColOrigin.
  ///
  /// In en, this message translates to:
  /// **'Funding Source'**
  String get reportStatementColOrigin;

  /// No description provided for @reportStatementColDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get reportStatementColDetails;

  /// No description provided for @reportCashTitle.
  ///
  /// In en, this message translates to:
  /// **'Cashbox Statement'**
  String get reportCashTitle;

  /// No description provided for @reportCashOpening.
  ///
  /// In en, this message translates to:
  /// **'Period opening'**
  String get reportCashOpening;

  /// No description provided for @reportCashClosing.
  ///
  /// In en, this message translates to:
  /// **'Period closing'**
  String get reportCashClosing;

  /// No description provided for @reportCashKindFilter.
  ///
  /// In en, this message translates to:
  /// **'Movement type'**
  String get reportCashKindFilter;

  /// No description provided for @reportCashNote.
  ///
  /// In en, this message translates to:
  /// **'Balance reflects all sources even when movements are filtered.'**
  String get reportCashNote;

  /// No description provided for @reportCashTableTitle.
  ///
  /// In en, this message translates to:
  /// **'Cashbox Movements'**
  String get reportCashTableTitle;

  /// No description provided for @reportCashColBalanceAfter.
  ///
  /// In en, this message translates to:
  /// **'Balance After'**
  String get reportCashColBalanceAfter;

  /// No description provided for @reportCashTransferFromDaily.
  ///
  /// In en, this message translates to:
  /// **'Transfer from daily'**
  String get reportCashTransferFromDaily;

  /// No description provided for @reportPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Receipt'**
  String get reportPaymentTitle;

  /// No description provided for @reportPaymentReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get reportPaymentReference;

  /// No description provided for @reportPaymentInvoiceRef.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number}'**
  String reportPaymentInvoiceRef(String number);

  /// No description provided for @reportPaymentDebtRef.
  ///
  /// In en, this message translates to:
  /// **'Debt settlement'**
  String get reportPaymentDebtRef;

  /// No description provided for @reportPaymentAmountPaid.
  ///
  /// In en, this message translates to:
  /// **'Amount paid'**
  String get reportPaymentAmountPaid;

  /// No description provided for @reportPaymentBalanceAfter.
  ///
  /// In en, this message translates to:
  /// **'Balance after this payment'**
  String get reportPaymentBalanceAfter;

  /// No description provided for @reportPaymentFundingSource.
  ///
  /// In en, this message translates to:
  /// **'Funding source'**
  String get reportPaymentFundingSource;

  /// No description provided for @galleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Components & Interaction States'**
  String get galleryTitle;

  /// No description provided for @gallerySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Development preview · Illustrative data'**
  String get gallerySubtitle;

  /// No description provided for @galleryFieldsSection.
  ///
  /// In en, this message translates to:
  /// **'Fields & States'**
  String get galleryFieldsSection;

  /// No description provided for @galleryAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount · Iraqi Dinar'**
  String get galleryAmountLabel;

  /// No description provided for @galleryFocusPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview Focus'**
  String get galleryFocusPreview;

  /// No description provided for @galleryDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get galleryDateLabel;

  /// No description provided for @galleryQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get galleryQuantityLabel;

  /// No description provided for @galleryInvalidLabel.
  ///
  /// In en, this message translates to:
  /// **'Invalid value'**
  String get galleryInvalidLabel;

  /// No description provided for @galleryInvalidValue.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get galleryInvalidValue;

  /// No description provided for @galleryInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Please review this value'**
  String get galleryInvalidError;

  /// No description provided for @gallerySelectLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get gallerySelectLabel;

  /// No description provided for @gallerySelectChoice.
  ///
  /// In en, this message translates to:
  /// **'Option'**
  String get gallerySelectChoice;

  /// No description provided for @galleryDisabledButton.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get galleryDisabledButton;

  /// No description provided for @galleryStatusSection.
  ///
  /// In en, this message translates to:
  /// **'Saving & Alerts'**
  String get galleryStatusSection;

  /// No description provided for @galleryStatusSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get galleryStatusSaving;

  /// No description provided for @galleryStatusSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device'**
  String get galleryStatusSaved;

  /// No description provided for @galleryStatusError.
  ///
  /// In en, this message translates to:
  /// **'Save failed. Please retry.'**
  String get galleryStatusError;

  /// No description provided for @galleryShowToast.
  ///
  /// In en, this message translates to:
  /// **'Show Toast'**
  String get galleryShowToast;

  /// No description provided for @galleryDisplayStatesSection.
  ///
  /// In en, this message translates to:
  /// **'Display States'**
  String get galleryDisplayStatesSection;

  /// No description provided for @galleryBadgeReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get galleryBadgeReady;

  /// No description provided for @galleryStandardDialog.
  ///
  /// In en, this message translates to:
  /// **'Standard Dialog'**
  String get galleryStandardDialog;

  /// No description provided for @gallerySampleBody.
  ///
  /// In en, this message translates to:
  /// **'Illustrative data'**
  String get gallerySampleBody;

  /// No description provided for @galleryTableDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get galleryTableDate;

  /// No description provided for @galleryTableDesc.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get galleryTableDesc;

  /// No description provided for @galleryTableAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount · IQD'**
  String get galleryTableAmount;

  /// No description provided for @galleryTableSampleDesc.
  ///
  /// In en, this message translates to:
  /// **'Illustrative entry'**
  String get galleryTableSampleDesc;

  /// No description provided for @gallerySearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get gallerySearch;

  /// No description provided for @galleryFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get galleryFrom;

  /// No description provided for @galleryTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get galleryTo;

  /// No description provided for @galleryPagination.
  ///
  /// In en, this message translates to:
  /// **'Page 1 of 2 · 60 results'**
  String get galleryPagination;

  /// No description provided for @demoSalesStatusBadge.
  ///
  /// In en, this message translates to:
  /// **'Ready for orders'**
  String get demoSalesStatusBadge;

  /// No description provided for @demoSalesHeldButton.
  ///
  /// In en, this message translates to:
  /// **'Held Orders · 1'**
  String get demoSalesHeldButton;

  /// No description provided for @demoSalesHeldToast.
  ///
  /// In en, this message translates to:
  /// **'Illustrative held order in session'**
  String get demoSalesHeldToast;

  /// No description provided for @demoSalesRecoveredDraft.
  ///
  /// In en, this message translates to:
  /// **'Your unfinished ticket was restored. Check the date and prices before confirming the sale.'**
  String get demoSalesRecoveredDraft;

  /// No description provided for @demoSalesPhotoAttribution.
  ///
  /// In en, this message translates to:
  /// **'Reference photos are illustrative'**
  String get demoSalesPhotoAttribution;

  /// No description provided for @demoSalesBadgeTwoItems.
  ///
  /// In en, this message translates to:
  /// **'2 items'**
  String get demoSalesBadgeTwoItems;

  /// No description provided for @demoSalesSubtotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get demoSalesSubtotalLabel;

  /// No description provided for @demoSalesTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get demoSalesTotalLabel;

  /// No description provided for @demoSalesCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Iraqi Dinar'**
  String get demoSalesCurrencyLabel;

  /// No description provided for @demoSalesToastNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Preview only · No sale recorded'**
  String get demoSalesToastNotRecorded;

  /// No description provided for @demoSalesSelectedToast.
  ///
  /// In en, this message translates to:
  /// **'Selected {name} · Preview'**
  String demoSalesSelectedToast(String name);

  /// No description provided for @demoCatGrills.
  ///
  /// In en, this message translates to:
  /// **'Grills'**
  String get demoCatGrills;

  /// No description provided for @demoCatChicken.
  ///
  /// In en, this message translates to:
  /// **'Chicken'**
  String get demoCatChicken;

  /// No description provided for @demoCatDulaimiya.
  ///
  /// In en, this message translates to:
  /// **'Dulaimiya'**
  String get demoCatDulaimiya;

  /// No description provided for @demoCatSides.
  ///
  /// In en, this message translates to:
  /// **'Sides'**
  String get demoCatSides;

  /// No description provided for @demoCatDrinks.
  ///
  /// In en, this message translates to:
  /// **'Drinks'**
  String get demoCatDrinks;

  /// No description provided for @demoStockBeef.
  ///
  /// In en, this message translates to:
  /// **'In stock 18 · In order 2 pcs'**
  String get demoStockBeef;

  /// No description provided for @demoStockChicken.
  ///
  /// In en, this message translates to:
  /// **'In stock 18 · In order 0 pcs'**
  String get demoStockChicken;

  /// No description provided for @demoStockGrill.
  ///
  /// In en, this message translates to:
  /// **'In stock 19 · In order 0 pcs'**
  String get demoStockGrill;

  /// No description provided for @demoStockRiceChicken.
  ///
  /// In en, this message translates to:
  /// **'In stock 20 · In order 0 pcs'**
  String get demoStockRiceChicken;

  /// No description provided for @demoStockRice.
  ///
  /// In en, this message translates to:
  /// **'In stock 20 · In order 1 pc'**
  String get demoStockRice;

  /// No description provided for @demoStockAppetizers.
  ///
  /// In en, this message translates to:
  /// **'In stock 20 · In order 0 pcs'**
  String get demoStockAppetizers;

  /// No description provided for @demoStockWater.
  ///
  /// In en, this message translates to:
  /// **'In stock 2 · In order 0 pcs'**
  String get demoStockWater;

  /// No description provided for @demoStockCola.
  ///
  /// In en, this message translates to:
  /// **'In stock 20 · In order 0 pcs'**
  String get demoStockCola;

  /// No description provided for @demoInvoiceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Illustrative supplier account'**
  String get demoInvoiceSubtitle;

  /// No description provided for @demoInvoiceToastNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Preview only · No invoice saved'**
  String get demoInvoiceToastNotSaved;

  /// No description provided for @demoInvoiceDefaultSupplier.
  ///
  /// In en, this message translates to:
  /// **'Illustrative Supplier'**
  String get demoInvoiceDefaultSupplier;

  /// No description provided for @demoInvoiceMaterialHint.
  ///
  /// In en, this message translates to:
  /// **'Choose or enter material name'**
  String get demoInvoiceMaterialHint;

  /// No description provided for @demoInvoicePiecePrice.
  ///
  /// In en, this message translates to:
  /// **'Piece price'**
  String get demoInvoicePiecePrice;

  /// No description provided for @demoInvoiceCartonCount.
  ///
  /// In en, this message translates to:
  /// **'Carton count'**
  String get demoInvoiceCartonCount;

  /// No description provided for @demoInvoiceCartonPrice.
  ///
  /// In en, this message translates to:
  /// **'Carton price'**
  String get demoInvoiceCartonPrice;

  /// No description provided for @demoInvoiceNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Optional invoice note'**
  String get demoInvoiceNoteHint;

  /// No description provided for @demoInvoiceTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Total · IQD'**
  String get demoInvoiceTotalLabel;

  /// No description provided for @demoInvoicePreviousBalance.
  ///
  /// In en, this message translates to:
  /// **'Previous Balance · IQD'**
  String get demoInvoicePreviousBalance;

  /// No description provided for @probeTitle.
  ///
  /// In en, this message translates to:
  /// **'Technical Probe — Test Data Only'**
  String get probeTitle;

  /// No description provided for @probeNote.
  ///
  /// In en, this message translates to:
  /// **'Isolated development workspace. These actions use synthetic test files only. Share or print success confirms system handoff, not physical delivery.'**
  String get probeNote;

  /// No description provided for @probeOpenFile.
  ///
  /// In en, this message translates to:
  /// **'Open Synthetic File'**
  String get probeOpenFile;

  /// No description provided for @probeExportFile.
  ///
  /// In en, this message translates to:
  /// **'Export Synthetic File'**
  String get probeExportFile;

  /// No description provided for @probeWriteReopen.
  ///
  /// In en, this message translates to:
  /// **'Write & Re-read Probe'**
  String get probeWriteReopen;

  /// No description provided for @probeReopenAfterRestart.
  ///
  /// In en, this message translates to:
  /// **'Read Saved After Restart'**
  String get probeReopenAfterRestart;

  /// No description provided for @probeGeneratePdf.
  ///
  /// In en, this message translates to:
  /// **'Generate Offline PDF'**
  String get probeGeneratePdf;

  /// No description provided for @probeSharePdf.
  ///
  /// In en, this message translates to:
  /// **'Open Share Sheet'**
  String get probeSharePdf;

  /// No description provided for @probePrintPdf.
  ///
  /// In en, this message translates to:
  /// **'Open Print Dialog'**
  String get probePrintPdf;

  /// No description provided for @probeStatusIdle.
  ///
  /// In en, this message translates to:
  /// **'Ready to test'**
  String get probeStatusIdle;

  /// No description provided for @probeStatusRunning.
  ///
  /// In en, this message translates to:
  /// **'Testing...'**
  String get probeStatusRunning;

  /// No description provided for @probeStatusSuccess.
  ///
  /// In en, this message translates to:
  /// **'Test complete'**
  String get probeStatusSuccess;

  /// No description provided for @probeStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Selection cancelled'**
  String get probeStatusCancelled;

  /// No description provided for @probeStatusFailure.
  ///
  /// In en, this message translates to:
  /// **'Test failed. You can retry.'**
  String get probeStatusFailure;

  /// No description provided for @probeIsolatedSessionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start isolated test session'**
  String get probeIsolatedSessionFailed;

  /// No description provided for @portableSelectedBackup.
  ///
  /// In en, this message translates to:
  /// **'the selected backup'**
  String get portableSelectedBackup;

  /// No description provided for @portableNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get portableNotSet;

  /// No description provided for @partiesReverifySave.
  ///
  /// In en, this message translates to:
  /// **'Re-verify Save'**
  String get partiesReverifySave;

  /// No description provided for @partiesUnsavedChangesBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes have not been saved yet.'**
  String get partiesUnsavedChangesBody;

  /// No description provided for @partiesNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get partiesNotesLabel;

  /// No description provided for @partiesPdfDelivered.
  ///
  /// In en, this message translates to:
  /// **'PDF handed off.'**
  String get partiesPdfDelivered;

  /// No description provided for @partiesExportCancelled.
  ///
  /// In en, this message translates to:
  /// **'Export cancelled; accounts unchanged.'**
  String get partiesExportCancelled;

  /// No description provided for @partiesExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed. Retry with the same version.'**
  String get partiesExportFailed;

  /// No description provided for @partiesExportUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Exporting this document is currently unavailable.'**
  String get partiesExportUnavailable;

  /// No description provided for @partiesPurchaseInvoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Invoices'**
  String get partiesPurchaseInvoicesTitle;

  /// No description provided for @partiesAmountIqd.
  ///
  /// In en, this message translates to:
  /// **'{amount} IQD'**
  String partiesAmountIqd(String amount);

  /// No description provided for @partiesLedgerSignedAmount.
  ///
  /// In en, this message translates to:
  /// **'{sign} {amount} IQD'**
  String partiesLedgerSignedAmount(String sign, String amount);

  /// No description provided for @reportActionShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get reportActionShare;

  /// No description provided for @reportActionPrint.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get reportActionPrint;

  /// No description provided for @reportCashKindManual.
  ///
  /// In en, this message translates to:
  /// **'Manual cashbox entry'**
  String get reportCashKindManual;

  /// No description provided for @reportCashKindExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get reportCashKindExpense;

  /// No description provided for @reportCashKindSupplierPayment.
  ///
  /// In en, this message translates to:
  /// **'Supplier payment'**
  String get reportCashKindSupplierPayment;

  /// No description provided for @reportProbeHeading.
  ///
  /// In en, this message translates to:
  /// **'Isolated technical test — sample data only'**
  String get reportProbeHeading;

  /// No description provided for @reportProbeSequence.
  ///
  /// In en, this message translates to:
  /// **'Sequence: {sequence}'**
  String reportProbeSequence(int sequence);

  /// No description provided for @accountingAmountIqd.
  ///
  /// In en, this message translates to:
  /// **'{amount} IQD'**
  String accountingAmountIqd(String amount);

  /// No description provided for @dailyCashFromDateLabel.
  ///
  /// In en, this message translates to:
  /// **'From date (YYYY-MM-DD)'**
  String get dailyCashFromDateLabel;

  /// No description provided for @dailyCashToDateLabel.
  ///
  /// In en, this message translates to:
  /// **'To date (YYYY-MM-DD)'**
  String get dailyCashToDateLabel;

  /// No description provided for @dailyCashMovementTitle.
  ///
  /// In en, this message translates to:
  /// **'{type} · {amount}'**
  String dailyCashMovementTitle(String type, String amount);

  /// No description provided for @dayDateReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Date correction reason'**
  String get dayDateReasonLabel;

  /// No description provided for @transferAvailableNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get transferAvailableNotRecorded;

  /// No description provided for @settingsAboutCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get settingsAboutCurrencyLabel;

  /// No description provided for @settingsReconcileReopen.
  ///
  /// In en, this message translates to:
  /// **'Reopen settings to read the saved state.'**
  String get settingsReconcileReopen;

  /// No description provided for @settingsReconcileFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not verify. Your edits are kept here.'**
  String get settingsReconcileFailed;

  /// No description provided for @settingsLanguageSessionOnly.
  ///
  /// In en, this message translates to:
  /// **'Your saved language could not be confirmed. This choice applies to this session only.'**
  String get settingsLanguageSessionOnly;

  /// No description provided for @shellUndoLegacySuccess.
  ///
  /// In en, this message translates to:
  /// **'Change undone. The record was kept.'**
  String get shellUndoLegacySuccess;

  /// No description provided for @shellUndoLegacyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not undo safely. Records and entries are unchanged.'**
  String get shellUndoLegacyFailed;

  /// No description provided for @shellUndoSessionSuccess.
  ///
  /// In en, this message translates to:
  /// **'Change undone. The change history was kept.'**
  String get shellUndoSessionSuccess;

  /// No description provided for @shellUndoSessionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not undo safely. The record was kept; the change may need a linked correction restored or a re-check.'**
  String get shellUndoSessionFailed;

  /// No description provided for @shellUndoVerifyBeforeLeaving.
  ///
  /// In en, this message translates to:
  /// **'Finish verifying the undo before leaving this page.'**
  String get shellUndoVerifyBeforeLeaving;

  /// No description provided for @uiDemoItemChickenDulaimiya.
  ///
  /// In en, this message translates to:
  /// **'Chicken Dulaimiya'**
  String get uiDemoItemChickenDulaimiya;

  /// No description provided for @uiDemoItemAppetizerPlate.
  ///
  /// In en, this message translates to:
  /// **'Appetizer Plate'**
  String get uiDemoItemAppetizerPlate;

  /// No description provided for @stockHistoryNoDataTitle.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get stockHistoryNoDataTitle;

  /// No description provided for @stockHistoryNoAccountsMessage.
  ///
  /// In en, this message translates to:
  /// **'Accounts are not available right now.'**
  String get stockHistoryNoAccountsMessage;

  /// No description provided for @productErrOperationCancelled.
  ///
  /// In en, this message translates to:
  /// **'Operation cancelled.'**
  String get productErrOperationCancelled;

  /// No description provided for @productNoPhotoStacked.
  ///
  /// In en, this message translates to:
  /// **'No\nphoto'**
  String get productNoPhotoStacked;

  /// No description provided for @productMinStockAlertLabel.
  ///
  /// In en, this message translates to:
  /// **'Alert when stock reaches (minimum)'**
  String get productMinStockAlertLabel;

  /// No description provided for @stockMovementNotesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get stockMovementNotesOptional;

  /// No description provided for @salesAmountIqd.
  ///
  /// In en, this message translates to:
  /// **'{amount} IQD'**
  String salesAmountIqd(String amount);

  /// No description provided for @salesHeldLineSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}} · {date}'**
  String salesHeldLineSummary(int count, String date);

  /// No description provided for @salesInventoryLowStockAlert.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item needs restocking} other{{count} items need restocking}}'**
  String salesInventoryLowStockAlert(int count);

  /// No description provided for @salesHistoryCompletedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 completed sale} other{{count} completed sales}}'**
  String salesHistoryCompletedCount(int count);

  /// No description provided for @salesHistoryVoidCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 voided sale} other{{count} voided sales}}'**
  String salesHistoryVoidCount(int count);

  /// No description provided for @salesHistoryTotalWithState.
  ///
  /// In en, this message translates to:
  /// **'{amount} IQD · {state}'**
  String salesHistoryTotalWithState(String amount, String state);

  /// No description provided for @salesReturnLineDetail.
  ///
  /// In en, this message translates to:
  /// **'{name} · {quantity} · {restock}'**
  String salesReturnLineDetail(String name, String quantity, String restock);

  /// No description provided for @salesCategoryCount.
  ///
  /// In en, this message translates to:
  /// **'{group} · {count}'**
  String salesCategoryCount(String group, int count);

  /// No description provided for @portableJournalEntryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry} other{{count} entries}}'**
  String portableJournalEntryCount(int count);

  /// No description provided for @portableReceiptCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 receipt} other{{count} receipts}}'**
  String portableReceiptCount(int count);

  /// No description provided for @portableByteCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 byte} other{{count} bytes}}'**
  String portableByteCount(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
