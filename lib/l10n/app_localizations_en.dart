// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Dakhl Restaurant';

  @override
  String get brandName => 'Dakhl';

  @override
  String get brandSubtitle => 'Restaurant Accounts';

  @override
  String get currencyCode => 'IQD';

  @override
  String get currencyFullName => 'Iraqi Dinar · IQD';

  @override
  String get navSales => 'Sales';

  @override
  String get navSaleHistory => 'Sales History';

  @override
  String get navInventory => 'Inventory';

  @override
  String get navExpenses => 'Daily Expenses';

  @override
  String get navStatement => 'Account Statement';

  @override
  String get navSuppliers => 'Suppliers';

  @override
  String get navInvoices => 'Purchase Invoices';

  @override
  String get navMaterials => 'Materials & Prices';

  @override
  String get navPayments => 'Payments';

  @override
  String get navCash => 'Cashbox';

  @override
  String get navCategories => 'Categories';

  @override
  String get navSettings => 'Settings';

  @override
  String get navSettingsDrawer => 'Settings & Backups';

  @override
  String get navGroupSalesInventory => 'Sales & Inventory';

  @override
  String get navGroupPurchasing => 'Purchasing & Suppliers';

  @override
  String get navGroupAccounts => 'Accounts';

  @override
  String get navGroupManagement => 'Management';

  @override
  String get shellMainMenuTooltip => 'Main menu';

  @override
  String get shellCloseMenu => 'Close menu';

  @override
  String get shellQuickAccess => 'Quick access';

  @override
  String get shellCustomizeShortcuts => 'Customize shortcuts';

  @override
  String get shellUndo => 'Undo';

  @override
  String get shellRetry => 'Retry';

  @override
  String get shellLoadingPrefs => 'Loading display settings...';

  @override
  String get shellReadFailed =>
      'Could not load settings; navigation applies to this session only.';

  @override
  String get shellSavingPrefs => 'Saving display settings...';

  @override
  String get shellConflictPrefs =>
      'Saved settings changed; reload before saving.';

  @override
  String get shellCommitUnknown => 'Could not confirm save; re-verify.';

  @override
  String get shellSaveFailed =>
      'Save failed. Your changes are kept; please retry.';

  @override
  String get shellSessionOnly =>
      'Display changes are for this session only; not saved to device.';

  @override
  String get shellSavedOnDevice => 'Saved on this device';

  @override
  String get shellPendingOperation =>
      'An operation could not be confirmed; verify that operation first.';

  @override
  String get shellSavingOperation => 'Saving operation...';

  @override
  String get shellDemoOnlyToast => 'Preview only';

  @override
  String get shortcutsDialogTitle => 'Top Bar Shortcuts';

  @override
  String shortcutSlotLabel(int number) {
    return 'Shortcut $number';
  }

  @override
  String get shortcutNone => 'No shortcut';

  @override
  String get shortcutsSaveButton => 'Save Shortcuts';

  @override
  String get shortcutsRereadSettings => 'Reload Settings';

  @override
  String get shortcutsConflictError =>
      'Saved settings changed; reload and review your choices before saving.';

  @override
  String get shortcutsSaveError =>
      'Could not save shortcuts. Your choices are preserved; try again.';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionSave => 'Save';

  @override
  String get actionSaveChanges => 'Save Changes';

  @override
  String get actionClose => 'Close';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionReverify => 'Re-verify';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionConfirmDelete => 'Confirm Delete';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionAdd => 'Add';

  @override
  String get actionEnable => 'Enable';

  @override
  String get actionDisable => 'Disable';

  @override
  String get actionPrevious => 'Previous';

  @override
  String get actionNext => 'Next';

  @override
  String get actionApplyFilter => 'Apply Filter';

  @override
  String get actionClearAll => 'Clear / All';

  @override
  String get actionResetFilters => 'Reset Filters';

  @override
  String get actionPickDate => 'Choose date';

  @override
  String get actionOpenPdf => 'Open PDF';

  @override
  String get actionSavePdf => 'Save PDF';

  @override
  String get actionSharePdf => 'Share PDF';

  @override
  String get actionPrintPdf => 'Print PDF';

  @override
  String get actionExportPdf => 'Export PDF';

  @override
  String get actionExportViewPdf => 'Export This View as PDF';

  @override
  String get commonAll => 'All';

  @override
  String get commonUnnamed => 'Unnamed';

  @override
  String get commonNotRecorded => 'Not recorded';

  @override
  String get commonNote => 'Note';

  @override
  String get commonNotesOptional => 'Notes (optional)';

  @override
  String get commonDate => 'Date';

  @override
  String get commonFromDate => 'From date';

  @override
  String get commonToDate => 'To date';

  @override
  String get commonDateYmdHint => 'YYYY-MM-DD';

  @override
  String get commonAmount => 'Amount';

  @override
  String get commonAmountIqd => 'Amount · IQD';

  @override
  String get commonReason => 'Reason';

  @override
  String get commonCorrectionReason => 'Correction reason';

  @override
  String get commonPiece => 'Piece';

  @override
  String commonWorkingPrefix(String label) {
    return 'Working: $label';
  }

  @override
  String get commonSavingIndicator => 'Saving';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonEmptyTitle => 'Nothing to show';

  @override
  String get commonEmptyMessage => 'Records will appear here once added.';

  @override
  String get commonCloseDialog => 'Close dialog';

  @override
  String get commonDiscardTitle => 'Unsaved changes';

  @override
  String get commonDiscardPrompt => 'Discard your unsaved changes?';

  @override
  String get commonDiscardSubtext => 'Staying keeps your current edits intact.';

  @override
  String get commonKeepEditing => 'Keep Editing';

  @override
  String get commonDiscardChanges => 'Discard Changes';

  @override
  String get commonPaginationLabel => 'Results pagination';

  @override
  String commonPageOf(int page, int count) {
    return 'Page $page of $count';
  }

  @override
  String get commonPreviousPage => 'Previous page';

  @override
  String get commonNextPage => 'Next page';

  @override
  String commonDecrease(String label) {
    return 'Decrease $label';
  }

  @override
  String commonIncrease(String label) {
    return 'Increase $label';
  }

  @override
  String get languageSectionTitle => 'App Language';

  @override
  String get languageSectionSubtitle =>
      'Switch the interface, typography, layout direction, and reports between English and Arabic. Changes apply immediately on this device.';

  @override
  String get languageFieldLabel => 'Display language';

  @override
  String get languageEnglishOption => 'English (Left-to-Right)';

  @override
  String get languageArabicOption => 'العربية · Arabic (Right-to-Left)';

  @override
  String get languageCurrentSummaryEn => 'English · Left-to-Right (LTR)';

  @override
  String get languageCurrentSummaryAr => 'Arabic · Right-to-Left (RTL)';

  @override
  String get languageReadoutLabel => 'Language & Direction';

  @override
  String get settingsPageTitle => 'Settings & Backups';

  @override
  String get settingsPageSubtitle =>
      'Configure Dakhl to fit your restaurant workflow.';

  @override
  String get settingsTabRestaurant => 'Restaurant & Receipt';

  @override
  String get settingsTabWorkflow => 'Sales & Shortcuts';

  @override
  String get settingsTabBackups => 'Backups & Data';

  @override
  String get settingsTabAbout => 'About Dakhl';

  @override
  String get settingsUnsavedStatus => 'You have unsaved changes';

  @override
  String get settingsSavedStatus => 'Settings saved';

  @override
  String get settingsDiscardEdits => 'Discard Edits';

  @override
  String get settingsSavedSuccess => 'Settings saved.';

  @override
  String get settingsSaveUnknown =>
      'Could not confirm save. Re-verify before trying again.';

  @override
  String get settingsSaveFailed =>
      'Could not save settings. Review values or reopen settings if accounts changed.';

  @override
  String get settingsAddPendingTypeFirst =>
      'Add or clear the typed order type before saving.';

  @override
  String get settingsInvalidOrderType =>
      'Enter a unique order type, keeping at least 1 active and at most 20 total.';

  @override
  String get settingsReceiptHeading => 'Your Restaurant Name on Every Receipt';

  @override
  String get settingsReceiptSubheading =>
      'Edit receipt details and preview how they will print before saving.';

  @override
  String get settingsReceiptFormTitle => 'Restaurant Receipt Identity';

  @override
  String get settingsRestaurantNameLabel => 'Restaurant name on receipt';

  @override
  String get settingsContactLabel => 'Phone or address · optional';

  @override
  String get settingsFooterLabel => 'Receipt footer message · optional';

  @override
  String get settingsLivePreviewTitle =>
      'Live preview · Dakhl / Cash Sale Receipt';

  @override
  String get settingsYourRestaurantPlaceholder => 'Your Restaurant Name';

  @override
  String get settingsPreviewColumns =>
      'Item                          Qty · Amount';

  @override
  String get settingsPreviewSampleBody =>
      'Order items will appear here during checkout';

  @override
  String get settingsPreviewNote => 'Changes apply to future receipts.';

  @override
  String get settingsWorkflowHeading => 'Faster Access, Clearer Checkout';

  @override
  String get settingsWorkflowSubheading =>
      'Choose your favorite shortcut pages and order types.';

  @override
  String get settingsTopBarShortcutsTitle => 'Top Bar Shortcuts';

  @override
  String get settingsTopBarShortcutsHint =>
      'Order shown here matches the quick-access bar.';

  @override
  String get settingsMoveShortcutEarlier => 'Move earlier';

  @override
  String get settingsOrderTypesTitle => 'Order Types';

  @override
  String get settingsOrderTypesHint =>
      'Manage your service types and default checkout type. Past saved receipts keep their original names.';

  @override
  String get settingsDefaultOrderTypeLabel => 'Default order type';

  @override
  String get settingsRenameOrderTypeTitle => 'Edit Order Type';

  @override
  String get settingsOrderTypeNameLabel => 'Order type name';

  @override
  String get settingsNewOrderTypeLabel => 'New order type';

  @override
  String get settingsMoveUp => 'Move up';

  @override
  String get settingsMoveDown => 'Move down';

  @override
  String get settingsManageListsTitle => 'Manage App Lists';

  @override
  String get settingsListCategories => 'Expense Categories';

  @override
  String get settingsListMaterials => 'Materials & Prices';

  @override
  String get settingsListInventory => 'Menu & Inventory';

  @override
  String get settingsAboutHeading => 'Dakhl, for Your Restaurant Accounts';

  @override
  String get settingsAboutSubtitle =>
      'A private, offline workspace for your daily restaurant operations.';

  @override
  String get settingsAboutAppVersion => 'App Version';

  @override
  String get settingsAboutStorageLabel => 'Storage';

  @override
  String get settingsAboutStorageValue => 'Local on this device';

  @override
  String get settingsAccountingNotesTitle => 'Accounting Rules';

  @override
  String get settingsAccountingNote1 =>
      'The daily register and cashbox are separate. The cashbox share is deducted once.';

  @override
  String get settingsAccountingNote2 =>
      'Remaining cash is not net profit. This tracks actual cash balances, not an income statement.';

  @override
  String get settingsAccountingNote3 =>
      'Supplier invoices record debt; supplier payments enter daily expenses and deduct from their funding source once.';

  @override
  String get settingsUndoLastChangeLabel => 'Undo last change';

  @override
  String get settingsUndoLastChangeButton => 'Undo Last Change';

  @override
  String get orderTypeDineIn => 'Dine-in';

  @override
  String get orderTypeTakeaway => 'Takeaway';

  @override
  String get orderTypeDelivery => 'Delivery';

  @override
  String get builtinCategorySamoon => 'Samoon';

  @override
  String get builtinCategoryBread => 'Bread';

  @override
  String get builtinCategoryFalafel => 'Falafel';

  @override
  String get builtinCategoryMarket => 'Market';

  @override
  String get builtinCategoryFallback => 'Category';

  @override
  String get statusAccountsLoading => 'Loading accounts...';

  @override
  String get statusAccountsAbsent => 'No saved accounts yet';

  @override
  String get statusAccountsSaving => 'Saving...';

  @override
  String get statusAccountsSaved => 'Saved on this device';

  @override
  String get statusAccountsProtected => 'Could not open accounts';

  @override
  String get statusAccountsCommitUnknown =>
      'Could not confirm save; re-verify.';

  @override
  String get statusAccountsConflict =>
      'Saved accounts changed; reload before continuing.';

  @override
  String get statusAccountsImportReady =>
      'Selected backup is ready to replace current accounts';

  @override
  String get statusAccountsRecoveryReady =>
      'Previous local copy is ready to restore';

  @override
  String get statusAccountsUnsupportedVersion => 'Unsupported file version';

  @override
  String get statusAccountsInvalidPayload => 'Invalid backup file';

  @override
  String get statusAccountsTooLarge => 'File exceeds maximum allowed size';

  @override
  String get statusAccountsNoPrevious => 'No previous local copy available';

  @override
  String get statusAccountsFileError => 'Could not open file';

  @override
  String get statusAccountsSaveFailed => 'Could not save';

  @override
  String get accountsPageTitle => 'Settings & Backups';

  @override
  String get accountsSectionTitle => 'Data & Backups';

  @override
  String get accountsFailedHint =>
      'Your edits are still displayed. Please retry.';

  @override
  String get accountsProtectedHint =>
      'Current accounts remain untouched. You can retry or inspect the previous local copy.';

  @override
  String get accountsSaveButton => 'Save Accounts';

  @override
  String get accountsImportButton => 'Import Accounts';

  @override
  String get accountsExportButton => 'Export Accounts';

  @override
  String get accountsRestorePreviousButton => 'Restore Previous Copy';

  @override
  String get accountsReplaceTitle => 'Replace current accounts?';

  @override
  String get accountsRestoreTitle => 'Restore previous local copy?';

  @override
  String get accountsReplaceBody =>
      'Current accounts will be replaced by the selected file. Your existing files are backed up first.';

  @override
  String get accountsRestoreBody =>
      'Current accounts will be replaced by the previous local copy. Your existing files remain preserved.';

  @override
  String get accountsReplaceConfirm => 'Replace Accounts';

  @override
  String get accountsChooseAnotherFile => 'Choose Another File';

  @override
  String get accountsCheckFilePrompt =>
      'Check the file and choose another backup. Current accounts were not changed.';

  @override
  String get accountsOpenFirstPrompt =>
      'Open or create an account in Settings first.';

  @override
  String get accountsPortableUnavailable =>
      'Complete account file service is unavailable.';

  @override
  String get portableErrUnsupportedVersion =>
      'Unsupported file version (requires version 12).';

  @override
  String get portableErrInvalidPayload => 'This file is not valid for import.';

  @override
  String get portableErrTooLarge => 'File is too large (20 MiB maximum).';

  @override
  String get portableErrConflict =>
      'Saved accounts changed; reload before continuing.';

  @override
  String get portableErrCommitUnknown => 'Could not confirm save; re-verify.';

  @override
  String get portableErrNoPrevious =>
      'No previous backup copy is available to restore.';

  @override
  String get portableErrNoPending => 'No backup is staged for import.';

  @override
  String get portableErrFileUnreadable => 'Could not open or read the file.';

  @override
  String get portableErrCancelled => 'File selection was cancelled.';

  @override
  String get portableErrBusy => 'Another operation is currently in progress.';

  @override
  String get portableErrDisposed => 'Transfer view was closed.';

  @override
  String get portableErrCorrupt => 'The file contents are invalid or damaged.';

  @override
  String get portableErrUnsavedImport =>
      'An imported backup is pending; cancel it first.';

  @override
  String get portableErrMissing => 'Account document was not found in storage.';

  @override
  String portableErrGeneric(String code) {
    return 'Could not complete operation ($code).';
  }

  @override
  String get portableBackupExportSuccess => 'Backup exported successfully.';

  @override
  String portableBackupExportFailed(String detail) {
    return 'Could not export accounts: $detail';
  }

  @override
  String portableBackupImportFailed(String detail) {
    return 'Could not import file: $detail';
  }

  @override
  String get portableImportReady =>
      'Selected backup is ready to review and confirm replacement.';

  @override
  String get portablePreviousReady =>
      'Previous copy is ready to review. Confirm restoration after inspecting details.';

  @override
  String get portableImportCancelled =>
      'Import cancelled; current accounts kept.';

  @override
  String portableConfirmImportBody(String name) {
    return 'Accounts will be replaced with \"$name\". A copy of your current data is saved automatically in backup history before replacement.';
  }

  @override
  String get portableImportSuccess =>
      'Accounts replaced and previous copy preserved.';

  @override
  String portableImportFailed(String detail) {
    return 'Could not replace accounts: $detail';
  }

  @override
  String get portableReconcileSuccess =>
      'Save confirmed and imported backup activated.';

  @override
  String portableReconcileFailed(String detail) {
    return 'Could not re-verify: $detail';
  }

  @override
  String get portableReloadSuccess => 'Account state refreshed from storage.';

  @override
  String portableReloadFailed(String detail) {
    return 'Could not refresh state: $detail';
  }

  @override
  String get portableBusySaving => 'Running operation and saving data...';

  @override
  String get portableUnknownBanner =>
      'Could not confirm save; re-verify the backup state.';

  @override
  String get portableReloadBanner =>
      'Saved accounts changed in storage; reload before continuing.';

  @override
  String get portablePreviousSummaryTitle => 'Previous Backup Summary';

  @override
  String get portableImportSummaryTitle => 'Selected Import Summary';

  @override
  String get portableCandidateBadge => 'Staged for Replacement';

  @override
  String get portableCandidateDescription =>
      'Accounts will be replaced with the records below once confirmed. The original file is preserved untouched first.';

  @override
  String get portableInfoRestaurantName => 'Restaurant name in backup';

  @override
  String get portableInfoJournalsCount => 'Daily journal entries';

  @override
  String get portableInfoReceiptsCount => 'Verified receipts';

  @override
  String get portableInfoCutoverDate => 'Financial ledger start date';

  @override
  String get portableInfoFileSize => 'File size';

  @override
  String portableBytes(int count) {
    return '$count bytes';
  }

  @override
  String get portableSchemaVersionLabel => 'Format version';

  @override
  String get portableCoverageDays => 'Days';

  @override
  String get portableCoverageCategories => 'Categories';

  @override
  String get portableCoverageProducts => 'Products';

  @override
  String get portableCoverageStockEntries => 'Stock entries';

  @override
  String get portableCoverageSales => 'Sales';

  @override
  String get portableCoverageReturns => 'Returns';

  @override
  String get portableCoverageSuppliers => 'Suppliers';

  @override
  String get portableCoverageMaterials => 'Materials';

  @override
  String get portableCoverageInvoices => 'Purchase invoices';

  @override
  String get portableCoveragePayments => 'Payments';

  @override
  String get portableCoverageDebts => 'Additional debts';

  @override
  String get portableCoverageTransactions => 'Cashbox transactions';

  @override
  String get portableCoverageTransfers => 'Daily-to-cashbox transfers';

  @override
  String get portableCoverageWorkers => 'Legacy worker records';

  @override
  String get portableCoverageSavings => 'Legacy advance entries';

  @override
  String get portableHeaderTitle => 'Extra Backups, Peace of Mind';

  @override
  String get portableHeaderSubtitle =>
      'Accounts save automatically on this device. Keep an extra copy somewhere independent.';

  @override
  String get portableBackupStatusTitle => 'Backup Status';

  @override
  String get portableBackupStatusDesc =>
      'Full account snapshot stored on this device.';

  @override
  String get portableCurrentRestaurantLabel => 'Current restaurant name';

  @override
  String get portableJournalsLabel => 'Journal records';

  @override
  String portableJournalsCount(int count) {
    return '$count entries';
  }

  @override
  String get portableReceiptsLabel => 'Verified receipts';

  @override
  String portableReceiptsCount(int count) {
    return '$count receipts';
  }

  @override
  String get portablePreviewPreviousButton => 'Preview Previous Copy';

  @override
  String get portableRefreshButton => 'Refresh Status';

  @override
  String get portableExportSectionTitle => 'Export Backup';

  @override
  String get portableExportSectionDesc =>
      'All accounts, sales, inventory, and settings in one version-12 file.';

  @override
  String get portableExportButton => 'Export Backup';

  @override
  String get portableExportRetryButton => 'Retry Export';

  @override
  String get portableImportSectionTitle => 'Import Saved Backup';

  @override
  String get portableImportSectionDesc =>
      'Replaces current accounts after preview and confirmation. Current data is backed up before replacement.';

  @override
  String get portableImportButton => 'Import Backup';

  @override
  String get portableReopenFailureTitle =>
      'Could not resume operations session';

  @override
  String portableReopenFailureBody(String error) {
    return 'Could not open the operations session after import ($error). Your saved account is safe in storage and can be reopened.';
  }

  @override
  String get portableReopenButton => 'Reopen Session';

  @override
  String get salesBreadcrumb => 'Sales / New Ticket';

  @override
  String get salesTitle => 'New Sale';

  @override
  String salesHeldButton(int count) {
    return 'Held Orders · $count';
  }

  @override
  String get salesShortcutsHelpButton => 'Shortcuts';

  @override
  String get salesShortcutsHelpBody =>
      'Cmd/Ctrl + K focuses product search. Cmd/Ctrl + Enter confirms cash checkout. Unsaved inputs are kept if saving fails.';

  @override
  String get salesCompactMode => 'Compact View';

  @override
  String get salesPhotoMode => 'Photo View';

  @override
  String get salesReloadOrder => 'Reload Saved Order';

  @override
  String get salesSavingOrder => 'Saving order';

  @override
  String get salesAllItems => 'All Items';

  @override
  String get salesSearchLabel => 'Search by item name or code...';

  @override
  String get salesNoItemsTitle => 'No items found';

  @override
  String get salesNoItemsMessage => 'Try a different search or category.';

  @override
  String get salesNoTicketTitle => 'No open ticket';

  @override
  String get salesNoTicketMessage =>
      'Open or create accounts in Settings to start selling.';

  @override
  String salesInStockAndOrder(String stock, String inCart, String unit) {
    return 'Stock $stock · In order $inCart $unit';
  }

  @override
  String salesInOrder(String inCart, String unit) {
    return 'In order $inCart $unit';
  }

  @override
  String salesAddItem(String name) {
    return 'Add $name';
  }

  @override
  String get salesOrderDetailsTitle => 'Order Details';

  @override
  String get salesSelectItemPrompt => 'Tap an item to add it to the order.';

  @override
  String salesItemQuantityLabel(String item) {
    return 'Quantity for $item';
  }

  @override
  String get salesRemoveItemTooltip => 'Remove item';

  @override
  String salesPricePerUnit(String price) {
    return '$price IQD / unit';
  }

  @override
  String salesSubtotal(String amount) {
    return 'Subtotal: $amount IQD';
  }

  @override
  String get salesOrderType => 'Order type';

  @override
  String get salesSaleDate => 'Sale date';

  @override
  String get salesDiscountIqd => 'Discount · IQD';

  @override
  String get salesCheckoutGatedNote =>
      'Checkout is unavailable until financial posting is active.';

  @override
  String get salesReverifySale => 'Re-verify Sale';

  @override
  String get salesConfirmCashSale => 'Confirm Cash Sale';

  @override
  String get salesHoldOrder => 'Hold Order';

  @override
  String get salesClearTicket => 'Clear Order';

  @override
  String get salesClearConfirmTitle => 'Clear current order?';

  @override
  String get salesClearConfirmBody =>
      'Unsaved items will be removed; held orders and saved sales remain untouched.';

  @override
  String get salesClearNotConfirmed =>
      'Order clear was not confirmed; your items are kept.';

  @override
  String get salesSaveFailedKeepInput =>
      'Could not confirm save. Your edits are kept; retry.';

  @override
  String get salesCheckoutFailed =>
      'Could not confirm sale; verify state before retrying.';

  @override
  String get salesSwapDefaultLabel => 'Held order';

  @override
  String get salesErrArchivedProduct =>
      'Remove the disabled item from the order to continue.';

  @override
  String get salesErrInsufficientStock =>
      'Order quantity exceeds available stock on the sale date; adjust quantity.';

  @override
  String get salesErrHeldLimit => 'Maximum of 40 held orders reached.';

  @override
  String get salesErrInvalidOrderType =>
      'Select an active order type before checkout.';

  @override
  String get salesErrFinalizedTicket =>
      'This sale is already finalized; open it from Sales History.';

  @override
  String get salesErrCommitUnknown =>
      'Could not confirm save; re-verify before repeating.';

  @override
  String get holdOrderTitle => 'Hold Order';

  @override
  String get holdOrderSubtitle =>
      'Save this order aside and open a fresh ticket.';

  @override
  String get holdOrderLabelField => 'Order label (optional)';

  @override
  String get holdOrderDiscardTitle => 'Discard order label?';

  @override
  String get holdOrderDiscardBody =>
      'The order is not held yet; your current ticket stays intact.';

  @override
  String get holdOrderDiscardButton => 'Discard Changes';

  @override
  String get holdOrderSubmit => 'Hold & New Order';

  @override
  String get holdOrderReverify => 'Re-verify Hold';

  @override
  String get holdOrderUnconfirmed =>
      'Could not confirm hold; re-verify before retrying.';

  @override
  String get heldOrdersTitle => 'Held Orders';

  @override
  String get heldOrdersEmptyTitle => 'No held orders';

  @override
  String get heldOrdersEmptyMessage =>
      'Hold an active ticket to resume it later.';

  @override
  String heldOrdersLineSummary(int count, String date) {
    return '$count items · $date';
  }

  @override
  String heldOrdersDeleteButton(String label) {
    return 'Delete $label';
  }

  @override
  String get heldOrdersDeleteTitle => 'Delete held order?';

  @override
  String heldOrdersDeleteBody(String label) {
    return '\"$label\" will be removed from held orders; saved sales are unaffected.';
  }

  @override
  String get heldOrdersDeleteConfirm => 'Delete Order';

  @override
  String get heldOrdersReverifyDelete => 'Re-verify Delete';

  @override
  String get heldOrdersReverifyAll => 'Re-verify Held Orders';

  @override
  String heldOrderAutoLabel(int number) {
    return 'Order $number';
  }

  @override
  String get salePaidTitle => 'Cash Sale Confirmed';

  @override
  String get salePaidBadge => 'Paid in Cash';

  @override
  String get salePaidMessage => 'Receipt saved and inventory updated.';

  @override
  String get salePaidPrint => 'Print Receipt';

  @override
  String get salePaidDetails => 'Receipt Details';

  @override
  String get salePaidNewOrderClose => 'New Order / Close';

  @override
  String get salePaidGenerateFailed => 'Could not generate receipt. Try again.';

  @override
  String get salePaidSentToPrint => 'Receipt sent to printer.';

  @override
  String get salePaidPdfOpened => 'PDF preview opened.';

  @override
  String get salePaidPdfShared => 'PDF handed off to system.';

  @override
  String get salePaidPdfSaved => 'PDF saved.';

  @override
  String get salePaidCancelled =>
      'Action cancelled; the sale is saved and was not duplicated.';

  @override
  String get salePaidDeliveryFailed =>
      'Could not deliver receipt; retry with the same copy.';

  @override
  String get salePaidDeliveryError =>
      'Could not deliver receipt; the sale remains saved.';

  @override
  String get saleHistoryBreadcrumb => 'Sales / Receipt History';

  @override
  String get saleHistoryTitle => 'Sales History';

  @override
  String get saleHistorySubtitle =>
      'Invoices preserve the item name and price at the time of sale, even if edited later.';

  @override
  String get saleHistoryNewSale => 'New Sale';

  @override
  String get saleHistoryQueryLabel => 'Receipt # or item name';

  @override
  String get saleHistoryStatusLabel => 'Status';

  @override
  String get saleHistoryStatusCompleted => 'Completed';

  @override
  String get saleHistoryStatusVoid => 'Voided';

  @override
  String get saleHistoryStatusPartialReturn => 'Partially Returned';

  @override
  String get saleHistoryStatusFullReturn => 'Fully Returned';

  @override
  String get saleHistoryPeriodToday => 'Today';

  @override
  String get saleHistoryPeriodMonth => 'This Month';

  @override
  String get saleHistoryInvalidFilter =>
      'Check the entered date range and filters.';

  @override
  String get saleHistoryNetMovementTitle => 'Net Sales Movement';

  @override
  String get saleHistoryNetMovementNote =>
      'After discounts, voids, and dated returns; not net profit.';

  @override
  String saleHistoryCompletedCount(int count) {
    return '$count completed sales';
  }

  @override
  String saleHistoryVoidCount(int count) {
    return '$count voided sales';
  }

  @override
  String saleHistoryRefundedBadge(String amount) {
    return 'Period returns $amount IQD';
  }

  @override
  String get saleHistoryReturnsSection => 'Returns in This Period';

  @override
  String get saleHistoryEmptyTitle => 'No receipts found';

  @override
  String get saleHistoryEmptyMessage => 'No sales match the current filter.';

  @override
  String get saleHistoryViewReceipt => 'View Receipt';

  @override
  String get saleHistoryColReceipt => 'Receipt';

  @override
  String get saleHistoryColDate => 'Date';

  @override
  String get saleHistoryColItems => 'Items';

  @override
  String get saleHistoryColTotal => 'Total · IQD';

  @override
  String get saleHistoryColStatus => 'Status';

  @override
  String get saleHistoryColAction => 'Receipt';

  @override
  String get saleHistorySortingUnavailable =>
      'Sales history sorting is currently unavailable';

  @override
  String get saleHistorySortingMessage =>
      'Could not sort saved receipts. Your data is safe and receipts can still be opened from their source.';

  @override
  String get saleHistoryNoAccountsTitle => 'No saved accounts';

  @override
  String get saleHistoryNoAccountsMessage =>
      'Open accounts to view sales history.';

  @override
  String get saleHistoryNotFound =>
      'Could not find the requested saved receipt.';

  @override
  String get saleHistoryVoidReceiptTitle => 'Voided Receipt';

  @override
  String get saleHistorySavedReceiptTitle => 'Saved Cash Receipt';

  @override
  String get saleHistoryReturnItemsButton => 'Return Items';

  @override
  String get saleHistoryVoidButton => 'Void Receipt';

  @override
  String get saleHistoryPdfCreateFailed => 'Could not generate PDF. Try again.';

  @override
  String get saleHistoryActionCancelled =>
      'Action cancelled; receipt unchanged.';

  @override
  String get saleHistoryDeliveryFailed =>
      'Could not complete action. Retry with the same copy.';

  @override
  String get saleHistoryDeliveryError =>
      'Could not create or send document. Receipt unchanged.';

  @override
  String saleHistoryReturnDateLine(String date) {
    return 'Return $date';
  }

  @override
  String get saleHistoryRestocked => 'Restocked';

  @override
  String get saleHistoryNotRestocked => 'Not restocked';

  @override
  String saleHistoryVoidDialogTitle(String number) {
    return 'Void Receipt $number';
  }

  @override
  String get saleHistoryVoidDialogSubtitle =>
      'Restores stock and excludes this receipt from sales totals.';

  @override
  String get saleHistoryVoidWarning =>
      'Confirm the customer refund; the sale is reversed on its original sale date.';

  @override
  String get saleHistoryVoidReasonLabel => 'Void reason';

  @override
  String get saleHistoryVoidReverify => 'Re-verify Void';

  @override
  String get saleHistoryVoidConfirm => 'Void Sale & Return Stock';

  @override
  String saleReturnDialogTitle(String number) {
    return 'Return for Receipt $number';
  }

  @override
  String get saleReturnDialogSubtitle =>
      'Cash refund from daily register while keeping the original receipt.';

  @override
  String get saleReturnDiscardTitle => 'Discard changes?';

  @override
  String get saleReturnDiscardBody =>
      'The return is not saved yet; closing leaves the receipt unchanged.';

  @override
  String get saleReturnIntro =>
      'Select returned quantities. Refund is calculated from the original sale price after proportional discount; the original receipt stays intact.';

  @override
  String saleReturnAvailable(String quantity, String unit) {
    return 'Available to return: $quantity $unit';
  }

  @override
  String saleReturnQtyLabel(String name) {
    return 'Return qty for $name';
  }

  @override
  String get saleReturnRestock => 'Return to stock';

  @override
  String get saleReturnRestockUntracked => 'Return to stock · untracked';

  @override
  String get saleReturnDateLabel => 'Return date';

  @override
  String get saleReturnDateError =>
      'Choose a date between the sale date and today.';

  @override
  String get saleReturnReasonLabel => 'Return reason';

  @override
  String get saleReturnEnterQtyPrompt =>
      'Enter a quantity to preview the refund amount.';

  @override
  String saleReturnRefundAmount(String amount) {
    return 'Refund amount: $amount IQD';
  }

  @override
  String get saleReturnDailyCashNote =>
      'Refunded from daily cash on the return date; does not deduct from the cashbox.';

  @override
  String get saleReturnConfirmCheckbox =>
      'I confirm refunding the displayed amount to the customer from daily cash';

  @override
  String get saleReturnUnavailable =>
      'Recording returns is currently unavailable for this account.';

  @override
  String get saleReturnReverify => 'Re-verify Return';

  @override
  String get saleReturnSubmit => 'Record Return & Refund';

  @override
  String get saleReturnPreviewError =>
      'Check available quantities; you cannot return more than sold.';

  @override
  String get saleReturnInputError =>
      'Verify date, reason, and quantities before saving.';

  @override
  String get saleReturnErrCashConfirm =>
      'Confirm the customer refund amount before saving.';

  @override
  String get saleReturnErrNoJournal =>
      'No eligible original posting found for this receipt; return not recorded.';

  @override
  String get saleReturnErrUnavailable =>
      'Recording returns is currently unavailable for this account.';

  @override
  String get saleReturnErrCommitUnknown =>
      'Could not confirm save. Re-verify before repeating the refund.';

  @override
  String get saleReturnErrStale =>
      'Accounts changed; reopen the receipt from the current account.';

  @override
  String get saleReturnErrGeneric =>
      'Could not save return; your inputs are kept. Check quantities, date, and reason.';

  @override
  String get inventoryTitle => 'Inventory';

  @override
  String get inventorySubtitle =>
      'Sellable products and stock levels. Each completed sale deducts stock automatically.';

  @override
  String get inventoryLoading => 'Loading inventory...';

  @override
  String get inventoryNoAccountsTitle => 'No saved accounts';

  @override
  String get inventoryNoAccountsMessage =>
      'Open Settings to set up accounts or import a backup.';

  @override
  String get inventoryEmptyMessage =>
      'Inventory items will appear here once added.';

  @override
  String get inventoryAddProduct => 'Add Item';

  @override
  String inventoryLowStockAlert(int count) {
    return '$count items need restocking';
  }

  @override
  String get inventoryShowLowStock => 'Show Low Stock';

  @override
  String get inventoryOpenSales => 'Open Sales';

  @override
  String get inventorySearchLabel => 'Search items';

  @override
  String get inventorySearchHint => 'Search by name, code, or group...';

  @override
  String get inventoryStatusFilterLabel => 'Status';

  @override
  String get inventoryFilterActive => 'Active';

  @override
  String get inventoryFilterAll => 'All';

  @override
  String get inventoryFilterLow => 'Low Stock';

  @override
  String get inventoryFilterOut => 'Out of Stock';

  @override
  String get inventoryFilterArchived => 'Disabled';

  @override
  String get inventoryGroupFilterLabel => 'Group';

  @override
  String get inventoryFirstProductTitle => 'Add your first menu item';

  @override
  String get inventoryFirstProductMessage =>
      'Enter a name, selling price, and opening quantity to start selling.';

  @override
  String get inventoryNoMatchTitle => 'No matching items';

  @override
  String get inventoryNoMatchMessage =>
      'Try a different search term or status filter.';

  @override
  String get inventoryColProduct => 'Item / Code';

  @override
  String get inventoryColPrice => 'Price · IQD';

  @override
  String get inventoryColAvailable => 'Available';

  @override
  String get inventoryColStatus => 'Status';

  @override
  String get inventoryColActions => 'Actions';

  @override
  String get inventoryGeneralGroup => 'General';

  @override
  String get inventoryUntracked => 'Untracked';

  @override
  String get inventoryMovementButton => 'Restock / Adjust';

  @override
  String get inventoryHistoryButton => 'History';

  @override
  String inventoryPaginationCaption(int page, int pageCount, int total) {
    return 'Page $page of $pageCount ($total items total)';
  }

  @override
  String get inventoryFooterNote =>
      'Inventory tracks sellable menu items in their own units. Supplier materials and purchase invoices are separate; record received stock or prepared batches here as a restock.';

  @override
  String inventoryCardPrice(String price) {
    return 'Price: $price IQD';
  }

  @override
  String inventoryCardAvailable(String quantity, String unit) {
    return 'Available: $quantity $unit';
  }

  @override
  String get productStatusDisabled => 'Disabled';

  @override
  String get productStatusUntracked => 'Untracked';

  @override
  String get productStatusOut => 'Out of Stock';

  @override
  String get productStatusLow => 'Low Stock';

  @override
  String get productStatusInStock => 'In Stock';

  @override
  String get productDialogAddTitle => 'Add Item';

  @override
  String get productDialogEditTitle => 'Edit Item';

  @override
  String get productDialogSubtitle =>
      'Selling price and stock are independent from supplier materials.';

  @override
  String get productNameLabel => 'Item name';

  @override
  String get productCodeLabel => 'Code / Barcode (optional)';

  @override
  String get productUnitLabel => 'Unit';

  @override
  String get productUnitLockedHelper => 'Unit is locked because history exists';

  @override
  String get productGroupLabel => 'Group (optional)';

  @override
  String get productPriceLabel => 'Selling price · IQD';

  @override
  String get productPhotoSectionTitle => 'Reference photo';

  @override
  String productPhotoSelected(String label) {
    return 'Selected photo: $label';
  }

  @override
  String get productPhotoNone => 'No reference photo';

  @override
  String productChoosePhotoTooltip(String label) {
    return 'Choose $label photo';
  }

  @override
  String get productNoPhoto => 'No photo';

  @override
  String get productTrackStockLabel => 'Track quantity for this item';

  @override
  String get productTrackStockLocked =>
      'Tracking is locked because stock movements or sales exist.';

  @override
  String get productTrackStockHint =>
      'Disable tracking for made-to-order dishes without fixed stock counts. Once movements are recorded, tracking cannot be changed.';

  @override
  String get productOpeningQtyLabel => 'Opening quantity';

  @override
  String get productOpeningDateLabel => 'Opening date';

  @override
  String get productOpeningNoteDefault => 'Opening stock';

  @override
  String get productMinStockLabel => 'Low-stock alert threshold';

  @override
  String get productMinStockLongLabel =>
      'Alert when stock falls to (minimum level)';

  @override
  String get productRestoreAction => 'Restore to Active Sales';

  @override
  String get productDisableAction => 'Temporarily Disable Item';

  @override
  String get productDisabledHint =>
      'This item is disabled and hidden from the sales screen.';

  @override
  String get productActiveHint =>
      'Disabling hides the item from sales while preserving all historical records.';

  @override
  String get productErrNegativePrice => 'Selling price cannot be negative.';

  @override
  String get productErrInvalidPrice =>
      'Enter a valid selling price within allowed limits.';

  @override
  String get productErrInvalidMinStock =>
      'Enter a valid minimum stock threshold within allowed limits.';

  @override
  String get productErrInvalidOpeningDate => 'Opening stock date is invalid.';

  @override
  String get productErrCancelled => 'Save cancelled.';

  @override
  String get photoBeefKebab => 'Beef Kebab';

  @override
  String get photoChickenKebab => 'Chicken Kebab';

  @override
  String get photoGrilledChicken => 'Grilled Chicken';

  @override
  String get photoDulaimiya => 'Dulaimiya';

  @override
  String get photoRedRice => 'Red Rice';

  @override
  String get photoAppetizers => 'Appetizers';

  @override
  String get photoWater => 'Water';

  @override
  String get photoCola => 'Soft Drink';

  @override
  String get stockMovementTitle => 'Restock or Adjust Inventory';

  @override
  String stockMovementSubtitle(String name, String quantity, String unit) {
    return '$name · Available $quantity $unit';
  }

  @override
  String get stockKindRestock => 'Restock';

  @override
  String get stockKindAdjustment => 'Adjustment';

  @override
  String get stockKindLoss => 'Spoilage / Waste';

  @override
  String get stockKindOpening => 'Opening';

  @override
  String get stockKindReversal => 'Reversal';

  @override
  String get stockKindSale => 'Sale';

  @override
  String get stockKindReturn => 'Return';

  @override
  String get stockMovementTypeLabel => 'Movement type';

  @override
  String get stockMovementQtyPrompt => 'Please enter a movement quantity.';

  @override
  String get stockMovementQtyAdjustmentLabel =>
      'Quantity (positive to add, negative to deduct)';

  @override
  String get stockMovementQtyAdjustmentShort => 'Quantity (+ or -)';

  @override
  String get stockMovementQtyAdjustmentHint => '+10 or -5';

  @override
  String stockMovementQtyUnitLabel(String unit) {
    return 'Quantity ($unit)';
  }

  @override
  String get stockMovementInvalidDate =>
      'Invalid movement date (use YYYY-MM-DD).';

  @override
  String get stockMovementReasonRequired =>
      'A reason is required for adjustments or spoilage/waste.';

  @override
  String stockMovementLossPrefix(String notes) {
    return 'Loss: $notes';
  }

  @override
  String get stockMovementReasonLabel => 'Reason (required)';

  @override
  String get stockMovementHintLoss => 'e.g., Spoiled during prep';

  @override
  String get stockMovementHintAdjustment => 'e.g., Physical stock count';

  @override
  String get stockMovementHintRestock =>
      'Purchase delivery or kitchen prep batch';

  @override
  String get stockMovementInfoNote =>
      'This records quantity only; purchase costs and supplier payments stay in Purchase Invoices and Payments.';

  @override
  String get stockHistoryTitle => 'Stock History';

  @override
  String stockHistorySubtitle(
    String name,
    String date,
    String quantity,
    String unit,
  ) {
    return '$name · Available as of $date: $quantity $unit';
  }

  @override
  String get stockHistoryInfoBanner =>
      'Ordered by movement date then entry time. Future entries are tagged; voided sales do not deduct stock, and returns restock only selected items.';

  @override
  String get stockHistoryEmptyTitle => 'No recorded movements';

  @override
  String get stockHistoryEmptyMessage =>
      'No stock entries or sales have been recorded for this item yet.';

  @override
  String get stockHistoryFutureBadge => 'Future Entry';

  @override
  String stockHistoryRunningBalance(String quantity, String unit) {
    return 'Balance: $quantity $unit';
  }

  @override
  String stockHistoryViewSale(String id) {
    return 'View Sale · $id';
  }

  @override
  String stockHistoryViewReturn(String id) {
    return 'View Return · $id';
  }

  @override
  String get stockHistoryReverseAction => 'Reverse Entry';

  @override
  String get stockHistoryColDate => 'Date';

  @override
  String get stockHistoryColMovement => 'Movement';

  @override
  String get stockHistoryColBalanceAfter => 'Balance After';

  @override
  String get stockHistoryColSource => 'Source / Details';

  @override
  String get stockHistoryColAction => 'Action';

  @override
  String stockHistoryPagination(int page, int pageCount, int total) {
    return 'Page $page of $pageCount ($total entries total)';
  }

  @override
  String get stockHistorySaleNotFound =>
      'Could not find the saved receipt; reload accounts.';

  @override
  String get stockHistorySaleOpenError =>
      'Could not open receipt details right now.';

  @override
  String get stockHistoryStaleReload =>
      'Accounts changed; reload stock history.';

  @override
  String get stockHistoryReturnSaleMissing =>
      'Could not find the original receipt for this return.';

  @override
  String stockHistoryReversalDetail(String id, String note) {
    return 'Correction for entry: $id$note';
  }

  @override
  String stockHistorySaleDetail(String id) {
    return 'Sale receipt ID: $id';
  }

  @override
  String stockHistoryReturnDetail(String id) {
    return 'Sale return ID: $id';
  }

  @override
  String get stockReversalTitle => 'Correct Stock Movement';

  @override
  String get stockReversalEnterReason => 'Please enter a correction reason.';

  @override
  String get stockReversalCancelled => 'Correction cancelled.';

  @override
  String stockReversalExplanation(String quantity, String date) {
    return 'Reverses quantity $quantity on its original date $date, keeping the original entry intact. You can then record the right quantity.';
  }

  @override
  String get stockReversalReasonHint => 'e.g., Data entry typo';

  @override
  String get stockReversalSubmit => 'Record Correction';

  @override
  String get catalogErrMissingProduct => 'Item was not found.';

  @override
  String get catalogErrDuplicateProduct =>
      'An item with this code or name already exists.';

  @override
  String get catalogErrStaleRevision =>
      'Saved data changed; reload before continuing.';

  @override
  String get catalogErrBusy => 'Another operation is in progress; please wait.';

  @override
  String get catalogErrDisposed => 'Form was closed.';

  @override
  String get catalogErrInvalidOpening =>
      'Opening stock quantity is invalid for a new item.';

  @override
  String get catalogErrMissingStockEntry =>
      'Requested stock movement was not found.';

  @override
  String get catalogErrInvalidReversal =>
      'Cannot reverse movement; it was already reversed or would leave negative stock.';

  @override
  String get catalogErrInvalidQuantity => 'Entered quantity is invalid.';

  @override
  String get catalogErrInsufficientStock =>
      'Insufficient stock available for this movement.';

  @override
  String get catalogErrCommitUnknown =>
      'Could not confirm save; re-verify accounts.';

  @override
  String get catalogErrInvalidPhoto => 'Selected item photo is not supported.';

  @override
  String get catalogErrRequiredName => 'Item name is required.';

  @override
  String get catalogErrRequiredReason =>
      'A movement or correction reason is required.';

  @override
  String get catalogErrZeroQuantity => 'Quantity must be non-zero.';

  @override
  String get catalogErrGeneric =>
      'Could not save change; your inputs are kept. Please retry.';

  @override
  String get dailyCashTitle => 'Cashbox';

  @override
  String get dailyExpensesTitle => 'Daily Expenses';

  @override
  String get dailyPrevDayTooltip => 'Previous day';

  @override
  String get dailyNextDayTooltip => 'Next day';

  @override
  String get dailyFixDateButton => 'Correct Date';

  @override
  String get dailyReviewDayButton => 'Day Review';

  @override
  String get dailyCashDirectButton => 'Direct Deposit / Withdrawal';

  @override
  String get dailyAddExpenseButton => 'Add Expense';

  @override
  String get dailyCategoriesButton => 'Categories';

  @override
  String dailyCashBalanceHeading(String amount) {
    return 'Cashbox Balance: $amount';
  }

  @override
  String get dailyCashExternalMappingNote =>
      'External deposits and withdrawals require an approved offsetting account before posting.';

  @override
  String get dailyCashTypeDeposit => 'Deposit';

  @override
  String get dailyCashTypeWithdrawal => 'Withdrawal';

  @override
  String get dailyCashOrderingUnavailable =>
      'Cashbox movement sorting is currently unavailable. Account data is safe.';

  @override
  String get dailyCashNoMovements => 'No movements match the current filter.';

  @override
  String dailyCashBalanceAfter(String amount) {
    return 'Balance after movement: $amount';
  }

  @override
  String get dailyCashEditTransferTooltip => 'Edit transfer';

  @override
  String get dailyCashEditMovementTooltip => 'Edit movement';

  @override
  String get dailyCashOpenPaymentTooltip => 'Open payment';

  @override
  String get dailyCashOpenExpenseTooltip => 'Open expense';

  @override
  String dailyNetSalesLine(String amount) {
    return 'Net sales collection for day after returns: $amount';
  }

  @override
  String get dailyMetricDailySpent => 'Daily Register Spent';

  @override
  String get dailyMetricTotalBalance => 'Daily Total Balance';

  @override
  String get dailyMetricExpensesTotal => 'Total Daily Expenses';

  @override
  String get dailyEditTotalBalanceButton => 'Edit Total Balance';

  @override
  String get dailyEditExpensesTotalButton => 'Edit Expenses Total';

  @override
  String get dailyDailyExpensesPanelTitle => 'Daily Register Expenses';

  @override
  String get dailyCashboxExpensesPanelTitle => 'Cashbox Expenses';

  @override
  String get dailyNoExpensesForDay => 'No expenses recorded for this day.';

  @override
  String get dailyEditExpenseTooltip => 'Edit expense';

  @override
  String get dailyCashboxExpensesTotalMetric => 'Total Cashbox Expenses';

  @override
  String get dailyRemainingCashMetric => 'Remaining Daily Cash';

  @override
  String get dailyRecordRemainingButton => 'Record Remaining Cash';

  @override
  String get dailyTransferRemainingNote =>
      'Transfers to the cashbox deduct from this remaining cash.';

  @override
  String get dailyTransferToCashboxButton => 'Transfer to Cashbox';

  @override
  String get dailyChickenTitle => 'Chicken Count';

  @override
  String get dailyChickenSubtitle =>
      'Counts only · excluded from financial totals';

  @override
  String dailyChickenUsed(String value) {
    return 'Chickens used: $value';
  }

  @override
  String dailyChickenLeft(String value) {
    return 'Chickens remaining: $value';
  }

  @override
  String get dailyChickenEditButton => 'Edit Counts';

  @override
  String get dailyReportExportRetryToast =>
      'Could not export report; report stays ready to retry.';

  @override
  String get dailyReportPrepareFailedToast => 'Could not prepare report.';

  @override
  String get dailyReportCollationFailedToast =>
      'Report unavailable right now; sorting requires an active collation service.';

  @override
  String get dailyPaymentNotFoundToast =>
      'Could not find the saved payment for this entry.';

  @override
  String get dailyPaymentNoteDebt => 'Debt';

  @override
  String dailyPaymentNoteInvoice(String number) {
    return 'Invoice $number';
  }

  @override
  String dailyPaymentNoteInvoiceDebt(String debt) {
    return ' · Debt $debt IQD';
  }

  @override
  String dailyPaymentNoteLine(String supplier, String target) {
    return 'Payment to $supplier · $target';
  }

  @override
  String get dailyDefaultSupplierName => 'Supplier';

  @override
  String get categoriesBreadcrumb => 'Expenses / Categories';

  @override
  String get categoriesTitle => 'Categories';

  @override
  String get categoriesSubtitle =>
      'Choose primary or additional for each category. Changes save automatically.';

  @override
  String get categoriesAddButton => 'Add Category';

  @override
  String get categoriesSaveFailedToast =>
      'Could not save. Previous classification kept; reload accounts before retrying.';

  @override
  String get categoriesSaveFailedBanner =>
      'Could not save change; saved data remains untouched.';

  @override
  String get categoriesEmpty => 'No categories yet. Add one to get started.';

  @override
  String get categoriesTypePrimary => 'Primary';

  @override
  String get categoriesTypeAdditional => 'Additional';

  @override
  String get categoriesBuiltInLabel => 'Built-in category';

  @override
  String get categoriesEditEnable => 'Edit / Enable';

  @override
  String get categoriesEditDisable => 'Edit / Disable';

  @override
  String get categoriesDialogEditTitle => 'Edit Category';

  @override
  String get categoriesDialogAddTitle => 'Add Category';

  @override
  String get categoriesDialogHintText =>
      'Category names are saved and appear across all days.';

  @override
  String get categoriesNameLabel => 'Category name';

  @override
  String get categoriesNamePlaceholder => 'e.g., Gas, Supplies, Wages...';

  @override
  String get categoriesTypeLabel => 'Category type';

  @override
  String get categoriesActiveToggle => 'Category active';

  @override
  String get categoriesDialogFooterNote =>
      'Each category accepts an amount and optional notes.';

  @override
  String get categoriesSaveButton => 'Save Category';

  @override
  String get categoriesSavingButton => 'Saving...';

  @override
  String get categoriesErrInvalidName =>
      'Enter a valid category name (up to 80 characters).';

  @override
  String get categoriesErrDuplicateName =>
      'A category with this name already exists.';

  @override
  String get categoriesErrGeneric =>
      'Could not save. Your inputs are kept; reload accounts before retrying.';

  @override
  String get expenseDialogAddTitle => 'Add Expense';

  @override
  String get expenseDialogEditTitle => 'Edit Expense';

  @override
  String get expenseDeleteTitle => 'Delete expense?';

  @override
  String get expenseDeleteBody =>
      'The expense will be removed from this day\'s register. Correction audit trail is preserved.';

  @override
  String get expenseDeleteButton => 'Delete Expense';

  @override
  String get expenseDateLabel => 'Date (YYYY-MM-DD)';

  @override
  String get expenseCategoryLabel => 'Category';

  @override
  String get expenseFundingLabel => 'Funding source';

  @override
  String get expenseFundingDaily => 'From Daily Register';

  @override
  String get expenseFundingCash => 'From Cashbox';

  @override
  String get expenseFundingShared => 'Split (Daily + Cashbox)';

  @override
  String get expenseDailyShareLabel => 'Daily share · IQD';

  @override
  String get expenseCashShareLabel => 'Cashbox share · IQD';

  @override
  String get expenseUneditableNote =>
      'Financial corrections require a verified original posting; data unchanged.';

  @override
  String get expenseSaveButton => 'Save Expense';

  @override
  String get expenseErrPending =>
      'Save was not confirmed; re-verify with the same action.';

  @override
  String get expenseErrGeneric =>
      'Could not save. Check date, amount, funding split, and correction reason.';

  @override
  String get transferDialogAddTitle => 'Transfer from Daily Cash to Cashbox';

  @override
  String get transferDialogEditTitle => 'Edit Cashbox Deposit';

  @override
  String get transferDeleteTitle => 'Delete cashbox transfer?';

  @override
  String get transferDeleteBody =>
      'Returns the amount to daily remaining cash. Correction audit trail is preserved.';

  @override
  String transferFromDay(String date) {
    return 'From day $date';
  }

  @override
  String transferAvailableDaily(String amount) {
    return 'Available daily remaining cash: $amount';
  }

  @override
  String get transferOneStepNote =>
      'Adds to the cashbox and deducts from daily remaining cash in one operation.';

  @override
  String get transferAmountLabel => 'Deposit amount · IQD';

  @override
  String get transferUneditableNote =>
      'This record has no eligible original posting for correction.';

  @override
  String get transferDeleteButton => 'Delete Deposit';

  @override
  String get transferConfirmButton => 'Confirm Deposit';

  @override
  String get transferSaveEditButton => 'Save Edit';

  @override
  String get transferErrPending =>
      'Save not confirmed; re-verify the same operation.';

  @override
  String get transferErrGeneric =>
      'Could not save. Check available balance and correction reason.';

  @override
  String get registerRemainingTitle => 'Remaining Cash';

  @override
  String get registerBalanceTitle => 'Total Daily Balance';

  @override
  String get registerTotalTitle => 'Expenses Total';

  @override
  String registerSubtitle(String date) {
    return 'Record for $date';
  }

  @override
  String get registerAutomaticLabel => 'Use automatic sum of categories';

  @override
  String get registerRemainingAmountLabel => 'Remaining cash · IQD';

  @override
  String get registerManualTotalLabel => 'Manual total · IQD';

  @override
  String get registerBalanceAmountLabel => 'Daily total balance · IQD';

  @override
  String get registerRemainingHelp =>
      'Record actual remaining cash after current recorded expenses. Later expense, sale, and transfer updates adjust it automatically.';

  @override
  String get registerBalanceHelp =>
      'The recorded total balance stays fixed after entry and does not alter other accounts.';

  @override
  String get registerTotalHelp =>
      'Manual total stays fixed until changed or switched back to automatic calculation.';

  @override
  String get registerClearBalanceButton => 'Clear Recorded Balance';

  @override
  String get registerSaveButton => 'Save Change';

  @override
  String get registerErrPending =>
      'Save not confirmed; re-verify before making changes.';

  @override
  String get registerErrGeneric =>
      'Could not save. Check amount and correction reason, then retry.';

  @override
  String get registerErrComplete =>
      'Could not complete save. Your inputs are preserved.';

  @override
  String get dayDateTitle => 'Correct Day Date';

  @override
  String get dayDateSubtitle =>
      'Move a day or date range while preserving the correction trail.';

  @override
  String get dayDateFromLabel => 'Original day · YYYY-MM-DD';

  @override
  String get dayDateRangeToggle => 'Correct a range of days';

  @override
  String get dayDateRangeEndLabel => 'Range end · YYYY-MM-DD';

  @override
  String get dayDateToLabel => 'New start date · YYYY-MM-DD';

  @override
  String get dayDatePreviewTitle => 'Date Move Preview';

  @override
  String dayDatePreviewMore(int count) {
    return 'And $count more days in range.';
  }

  @override
  String get dayDatePreviewPrompt =>
      'Choose a recorded day and a new conflict-free date to preview.';

  @override
  String get dayDateScopeNote =>
      'Includes the day record, expenses, payments, transfers, and eligible direct movements. Standalone sales and invoices keep their original dates.';

  @override
  String get dayDateConfirmButton => 'Confirm Date Correction';

  @override
  String get dayDateErrConfirm =>
      'Could not confirm date correction. Inputs kept; records require valid original postings and conflict-free target dates.';

  @override
  String get dayDateErrInput =>
      'Check dates and correction reason. Select a recorded day and a conflict-free target date.';

  @override
  String get cashAdjustmentAddTitle => 'Direct Cashbox Movement';

  @override
  String get cashAdjustmentEditTitle => 'Edit Cashbox Movement';

  @override
  String get cashAdjustmentSubtitle =>
      'Direct deposit or withdrawal with date and note.';

  @override
  String get cashAdjustmentDeleteTitle => 'Delete cashbox movement?';

  @override
  String get cashAdjustmentDeleteBody =>
      'The deletion reason is recorded and the original movement effect is reversed.';

  @override
  String get cashAdjustmentDeleteButton => 'Delete Movement';

  @override
  String get cashAdjustmentUnmapped =>
      'Saving is unavailable until an approved offsetting account is configured for this movement.';

  @override
  String get cashAdjustmentIneligible =>
      'No eligible original posting exists to correct this movement. Saved details remain view-only.';

  @override
  String get cashAdjustmentTypeLabel => 'Movement type';

  @override
  String get cashAdjustmentSaveButton => 'Save Movement';

  @override
  String get cashAdjustmentReverifyButton => 'Re-verify Movement';

  @override
  String get cashAdjustmentErrPending =>
      'Could not confirm save. Re-verify the same movement before retrying.';

  @override
  String get cashAdjustmentErrFailed =>
      'Movement not saved. Check inputs and eligibility, then retry.';

  @override
  String get cashAdjustmentErrPrepare =>
      'Could not prepare movement. Verify date, amount, and correction reason.';

  @override
  String get chickenDialogTitle => 'Chicken Count';

  @override
  String chickenDialogSubtitle(String date) {
    return 'Counts for $date';
  }

  @override
  String get chickenUsedLabel => 'Chickens used';

  @override
  String get chickenLeftLabel => 'Chickens remaining';

  @override
  String get chickenNote =>
      'Counts are for operational tracking only and do not enter financial expense totals.';

  @override
  String get chickenVerifySaveButton => 'Verify Save';

  @override
  String get chickenErrUnavailable =>
      'Save is currently unavailable. Finish pending actions or refresh accounts first.';

  @override
  String get chickenErrPending =>
      'Save not confirmed. Reload to verify before editing.';

  @override
  String get chickenErrFailed =>
      'Could not save. Check counts or reopen after refreshing accounts.';

  @override
  String get statementTitle => 'Account Statement';

  @override
  String get statementSubtitle =>
      'Review paid expenses over a period, filtering by category and funding source.';

  @override
  String get statementFilterTitle => 'Filter Statement';

  @override
  String get statementFilterHint =>
      'Categories are ranked from highest to lowest spending under your filters.';

  @override
  String get statementCategoryLabel => 'Category';

  @override
  String get statementAllCategories => 'All Categories';

  @override
  String get statementFundingLabel => 'Funding source';

  @override
  String get statementFundingDaily => 'Daily Register';

  @override
  String get statementFundingCash => 'Cashbox';

  @override
  String get statementTotalFiltered => 'Filtered Total';

  @override
  String get statementDailyShare => 'Daily Share';

  @override
  String get statementCashShare => 'Cashbox Share';

  @override
  String get statementItemCount => 'Entries';

  @override
  String statementActiveRange(String from, String to) {
    return 'Displayed period: $from — $to · Changes apply after clicking Apply Filter';
  }

  @override
  String get statementRangeStart => 'Beginning of records';

  @override
  String get statementRangeEnd => 'End of records';

  @override
  String get statementTopCategoriesTitle => 'Top Spending by Category';

  @override
  String get statementNoExpensesInRange =>
      'No expenses recorded in this period.';

  @override
  String get statementMovementsTitle => 'Movement Details';

  @override
  String get statementNoExpensesInView => 'No expenses recorded in this view.';

  @override
  String get statementExpenseDetailTitle => 'Expense Details';

  @override
  String statementOriginalAmount(String amount) {
    return 'Original amount: $amount IQD';
  }

  @override
  String statementFundingSplit(String daily, String cash) {
    return 'Funding split: $daily daily · $cash cashbox';
  }

  @override
  String get statementInvalidPeriod => 'Choose a valid period for the report.';

  @override
  String get dayReviewTitle => 'Day Review';

  @override
  String get dayReviewIntro =>
      'Quick read-only review of this day without closing or altering accounts. Checkmarks are local to this window.';

  @override
  String get dayReviewCheckExpenses => 'Reviewed sales and expenses';

  @override
  String get dayReviewNetSales => 'Net Sales Movement';

  @override
  String get dayReviewReturnsOnDay => 'Returns on This Day';

  @override
  String get dayReviewDailySpent => 'Daily Register Spent';

  @override
  String get dayReviewCashSpent => 'Cashbox Spent';

  @override
  String get dayReviewNotNetProfitNote =>
      'These are cash-flow figures, not net profit.';

  @override
  String get dayReviewCheckRemaining => 'Counted actual remaining cash';

  @override
  String get dayReviewRemainingUnrecorded => 'Remaining cash not recorded yet';

  @override
  String dayReviewRemainingRecorded(String amount) {
    return '$amount recorded. Do not double-count sales into the physical count.';
  }

  @override
  String get dayReviewRecordRemainingButton =>
      'Record Remaining & Preview Total';

  @override
  String get dayReviewTransferOptional => 'Transfer to Cashbox · Optional';

  @override
  String get dayReviewTransferHint =>
      'Deducts from daily register and adds to cashbox once.';

  @override
  String get dayReviewKeepReport => 'Keep a Copy';

  @override
  String get dayReviewExportDailyPdf => 'Export Daily Expenses PDF';

  @override
  String get reportPrepareFailed =>
      'Could not prepare report on this device. Saved data is unchanged.';

  @override
  String get reportGenerateFailed => 'Could not generate report. Try again.';

  @override
  String get reportDelivered => 'File handed off to system.';

  @override
  String get reportCancelled => 'Action cancelled.';

  @override
  String get reportActionFailed =>
      'Could not confirm action. Saved report is unchanged.';

  @override
  String get reportNoRows => 'No records in this view.';

  @override
  String get pdfViewerNoPage => 'No page exists at this number.';

  @override
  String get pdfViewerLoadFailed => 'Could not open report page. Try again.';

  @override
  String pdfViewerPageNumber(int page) {
    return 'Page $page';
  }

  @override
  String partiesBreadcrumb(String section) {
    return 'Suppliers / $section';
  }

  @override
  String get partiesNoAccountsTitle => 'No saved accounts';

  @override
  String get partiesNoAccountsMessage =>
      'Open accounts to view suppliers and purchases.';

  @override
  String get partiesAddMaterialButton => 'Add Material';

  @override
  String get partiesRecordPaymentButton => 'Record Payment';

  @override
  String get partiesAddInvoiceButton => 'Add Invoice';

  @override
  String get partiesAddSupplierButton => 'Add Supplier';

  @override
  String get partiesReverifyLastOp => 'Re-verify Previous Operation';

  @override
  String get partiesSearchMaterials => 'Search materials';

  @override
  String get partiesSearchSupplierOrNote => 'Search supplier or note';

  @override
  String get partiesMaterialSortingUnavailable =>
      'Material sorting is currently unavailable.';

  @override
  String get partiesMaterialFilterLabel => 'Material in invoices';

  @override
  String get partiesAllMaterials => 'All Materials';

  @override
  String get partiesSupplierFilterLabel => 'Supplier in invoices';

  @override
  String get partiesAllSuppliers => 'All Suppliers';

  @override
  String get partiesInvalidDates => 'Check the entered dates.';

  @override
  String get partiesShowArchived => 'Show disabled';

  @override
  String partiesMaterialRateLine(
    String unit,
    String carton,
    String piece,
    String archived,
  ) {
    return '$unit · Carton $carton / Piece $piece IQD$archived';
  }

  @override
  String get partiesArchivedSuffix => ' · Disabled';

  @override
  String get partiesEditMaterial => 'Edit Material';

  @override
  String get partiesNoMaterialsTitle => 'No saved materials';

  @override
  String get partiesNoMaterialsMessage =>
      'Add a shared material with default prices to reuse across suppliers.';

  @override
  String get partiesNoSuppliersTitle => 'No suppliers yet';

  @override
  String get partiesNoSuppliersMessage =>
      'Add a supplier to start recording purchase invoices.';

  @override
  String get partiesChooseSupplier => 'Select supplier';

  @override
  String partiesCurrentBalanceOwed(String amount) {
    return 'Current balance owed: $amount IQD';
  }

  @override
  String get partiesEditSupplier => 'Edit Supplier';

  @override
  String get partiesNewInvoice => 'New Invoice';

  @override
  String get partiesTabInvoices => 'Invoices';

  @override
  String get partiesTabDebts => 'Debts';

  @override
  String get partiesTabMaterials => 'Shared Materials';

  @override
  String get partiesTabLedger => 'Statement';

  @override
  String get partiesLedgerSortingUnavailable =>
      'Sorted supplier statement is unavailable right now. Your data is safe.';

  @override
  String partiesLedgerRowBalances(String before, String balance) {
    return 'Prior balance $before · Balance $balance';
  }

  @override
  String get partiesReverifyOpening => 'Re-verify Opening Debt Change';

  @override
  String get partiesOpeningAdjustmentsTitle => 'Opening Debt Adjustments';

  @override
  String partiesOpeningAdjustmentRange(String before, String after) {
    return 'From $before to $after IQD';
  }

  @override
  String get partiesOpeningHistoryError =>
      'Could not verify opening debt history. Current records remain saved.';

  @override
  String get partiesDebtsSortingUnavailable =>
      'Debt sorting is unavailable right now. Your data is safe.';

  @override
  String get partiesAdditionalDebtMappingNote =>
      'Saving additional debts requires an approved offsetting account. Current records remain saved.';

  @override
  String get partiesAddDebtButton => 'Add Debt';

  @override
  String get partiesReverifyDebtButton => 'Re-verify Previous Debt';

  @override
  String get partiesEditDebtButton => 'Edit Debt';

  @override
  String get partiesDeleteDebtButton => 'Delete Debt';

  @override
  String get partiesDebtVerified => 'Debt save confirmed.';

  @override
  String get partiesDebtRetryPrompt =>
      'Could not verify; retry the same operation.';

  @override
  String get partiesDebtDeleteTitle => 'Delete Debt';

  @override
  String get partiesDebtAddTitle => 'Add Debt';

  @override
  String get partiesDebtEditTitle => 'Edit Debt';

  @override
  String get partiesDebtDeleteConfirm => 'Confirm Delete Debt';

  @override
  String get partiesDebtSaveButton => 'Save Debt';

  @override
  String get partiesDebtUnmappedPreview =>
      'Saving is unavailable until an offsetting debt account is approved. This preview makes no changes.';

  @override
  String get partiesDebtDateLabel => 'Debt date';

  @override
  String get partiesDebtAmountLabel => 'Debt amount';

  @override
  String get partiesDebtNoteLabel => 'Debt note';

  @override
  String get partiesInvoicesSortingUnavailable =>
      'Purchase invoice sorting is unavailable right now. Your data is safe.';

  @override
  String get partiesNoInvoicesTitle => 'No invoices';

  @override
  String get partiesNoInvoicesMessage =>
      'Add a supplier invoice or adjust your filters.';

  @override
  String partiesInvoiceRowSummary(
    String date,
    String total,
    String paid,
    String due,
  ) {
    return '$date · Total $total · Paid $paid · Due $due IQD';
  }

  @override
  String get partiesSavedInvoiceLines => 'Saved Invoice Lines';

  @override
  String partiesInvoiceLineDetail(
    String cartons,
    String pieces,
    String cartonPrice,
    String piecePrice,
  ) {
    return 'Cartons $cartons · Unit qty $pieces\nCarton price $cartonPrice / Unit price $piecePrice';
  }

  @override
  String get partiesInvoiceDetailsEditButton => 'Details & Edit Invoice';

  @override
  String get partiesDeleteInvoiceButton => 'Delete Invoice';

  @override
  String get partiesAnalysisSortingUnavailable =>
      'Purchase analysis sorting is unavailable right now. Your data is safe.';

  @override
  String get partiesAnalysisTitle => 'Purchase Analysis';

  @override
  String partiesAnalysisUnitLine(
    String name,
    String unit,
    String cartons,
    String pieces,
  ) {
    return '$name · $unit: $cartons cartons · $pieces $unit';
  }

  @override
  String partiesAnalysisTotalsLine(String amount, int count) {
    return 'Total $amount IQD · $count invoices';
  }

  @override
  String get partiesPriceChangesTitle => 'Price Changes';

  @override
  String get partiesPriorPrices => 'Previous Prices';

  @override
  String get partiesNextPrices => 'Next Prices';

  @override
  String get partiesPriceChangeHint =>
      'Price changes appear after recording multiple purchases of a material at different prices.';

  @override
  String partiesPriceChangeDetail(
    String cartonPrice,
    String piecePrice,
    String cartonDelta,
    String pieceDelta,
  ) {
    return 'Carton price $cartonPrice · Piece price $piecePrice\nChange $cartonDelta per carton · $pieceDelta per piece';
  }

  @override
  String get partiesPaymentsSortingUnavailable =>
      'Payments sorting is unavailable right now. Your data is safe.';

  @override
  String get partiesNoPaymentsTitle => 'No payments';

  @override
  String get partiesNoPaymentsMessage => 'Saved supplier payments appear here.';

  @override
  String get partiesPaymentReceiptPdf => 'Receipt PDF';

  @override
  String get partiesEditPaymentButton => 'Edit Payment';

  @override
  String get partiesDeletePaymentButton => 'Delete Payment';

  @override
  String get partiesPaymentOpenError =>
      'Could not open the saved payment; re-verify the source movement.';

  @override
  String get partiesSupplierAddTitle => 'Add Supplier';

  @override
  String get partiesSupplierEditTitle => 'Edit Supplier';

  @override
  String get partiesSupplierNameLabel => 'Supplier name';

  @override
  String get partiesPhoneLabel => 'Phone';

  @override
  String get partiesExpenseCategoryLabel => 'Expense category';

  @override
  String get partiesDisableSupplier => 'Disable supplier in new invoices';

  @override
  String get partiesOpeningDebtLabel => 'Prior debt at registration';

  @override
  String get partiesOpeningReasonLabel => 'Opening debt adjustment reason';

  @override
  String get partiesOpeningDebtHint =>
      'Adjusting opening debt does not change cash or paid expenses. A reason is required.';

  @override
  String get partiesOpeningAuditHint =>
      'Opening balances are corrected with a documented entry and are excluded from quick undo.';

  @override
  String get partiesOpeningPathRequired =>
      'Changing opening debt requires the verified opening-balance flow. This form saves supplier metadata only.';

  @override
  String get partiesMaterialAddTitle => 'Add Shared Material';

  @override
  String get partiesMaterialEditTitle => 'Edit Shared Material';

  @override
  String get partiesMaterialNameLabel => 'Material name';

  @override
  String get partiesMaterialUnitLabel => 'Unit of measure';

  @override
  String get partiesCartonPriceLabel => 'Carton price · IQD';

  @override
  String get partiesPiecePriceLabel => 'Piece price · IQD';

  @override
  String get partiesDisableMaterial => 'Disable material in new invoices';

  @override
  String get partiesMaterialDefaultPriceHint =>
      'Updating default prices never changes saved invoices; each invoice retains the prices recorded at entry.';

  @override
  String get partiesInvoiceNewTitle => 'New Invoice';

  @override
  String get partiesInvoiceEditTitle => 'Invoice Details & Edit';

  @override
  String get partiesInvoiceSaveWithPay => 'Save Invoice & Payment';

  @override
  String get partiesInvoiceSave => 'Save Invoice';

  @override
  String get partiesSupplierLabel => 'Supplier';

  @override
  String get partiesInvoiceNumberLabel => 'Invoice number';

  @override
  String get partiesInvoiceDateLabel => 'Invoice date';

  @override
  String get partiesInvoiceLinesTitle => 'Invoice Materials';

  @override
  String get partiesSavedMaterialLabel => 'Saved material';

  @override
  String get partiesQtyPiecesLabel => 'Quantity (pieces)';

  @override
  String get partiesCartonSectionTitle => 'Carton / Unit of Measure';

  @override
  String get partiesQtyCartonsLabel => 'Quantity (cartons)';

  @override
  String partiesLineTotal(String total) {
    return 'Line total: $total';
  }

  @override
  String get partiesRemoveLineButton => 'Remove Material';

  @override
  String get partiesAddLineButton => 'Add Material';

  @override
  String get partiesFractionHint =>
      'Quantities accept up to 3 decimals; line totals round to the nearest dinar.';

  @override
  String partiesInvoiceTotal(String amount) {
    return 'Invoice total: $amount IQD';
  }

  @override
  String get partiesPayNowLabel => 'Pay now · 0 if credit';

  @override
  String get partiesPaymentSourceLabel => 'Payment source';

  @override
  String get partiesSourceDaily => 'Daily';

  @override
  String get partiesSourceCash => 'Cashbox';

  @override
  String get partiesSourceShared => 'Split';

  @override
  String get partiesFromDailyLabel => 'From Daily';

  @override
  String get partiesFromCashLabel => 'From Cashbox';

  @override
  String get partiesEditPaymentsElsewhereNote =>
      'Recorded payments are edited from Account Statement or Payments.';

  @override
  String get partiesPostingUnavailableNote =>
      'Financial saving is currently unavailable; saved records remain unchanged.';

  @override
  String get partiesPaymentNewTitle => 'Record Payment';

  @override
  String get partiesPaymentEditTitle => 'Edit Payment';

  @override
  String get partiesPaymentSaveButton => 'Save Payment';

  @override
  String get partiesInvoiceOrDebtLabel => 'Invoice / Debt';

  @override
  String get partiesDebtOption => 'General Debt';

  @override
  String get partiesPaymentAmountLabel => 'Payment amount';

  @override
  String get partiesPaymentDateLabel => 'Payment date';

  @override
  String get partiesPaymentCategoryLabel => 'Expense category on payment';

  @override
  String get partiesPaymentLockedNote =>
      'Financial saving is currently unavailable; the saved payment remains unchanged.';

  @override
  String partiesPaymentAllocationExisting(
    String invoiceAmount,
    String debtAmount,
  ) {
    return '\nTo invoice: $invoiceAmount IQD · To debt: $debtAmount IQD';
  }

  @override
  String get partiesPaymentAllocationInvalid =>
      '\nEnter a valid amount and funding source within available limits.';

  @override
  String partiesPaymentAvailability(
    String due,
    String debt,
    String max,
    String allocation,
  ) {
    return 'Remaining on invoice: $due IQD · Available debt: $debt IQD\nMaximum payable: $max IQD$allocation';
  }

  @override
  String get partiesPaymentEnterDatePrompt =>
      'Enter a valid date to see available payable amounts.';

  @override
  String get partiesDeleteInvoiceTitle => 'Delete Invoice';

  @override
  String get partiesDeletePaymentTitle => 'Delete Payment';

  @override
  String get partiesDeleteInvoiceBlockedNote =>
      'Cannot delete an invoice with linked payments; delete or edit its payments first.';

  @override
  String get partiesDeletePaymentEffectNote =>
      'Deleting returns the payment amount to its funding source and preserves the correction trail.';

  @override
  String get partiesErrUnmappedGap =>
      'The offsetting debt account is not approved yet; accounts unchanged.';

  @override
  String get partiesErrOpeningUnderfunds =>
      'Adjusted opening debt does not cover recorded payments; accounts unchanged.';

  @override
  String get partiesErrUnmappedOpeningEquity =>
      'The opening balance equity account is not approved yet; accounts unchanged.';

  @override
  String get partiesErrInvalidOpeningHistory =>
      'Could not verify opening debt history. Current records remain saved.';

  @override
  String get partiesErrCrossCutover =>
      'This older record has no verified original posting; correction is unavailable.';

  @override
  String get reportFactHeaderItem => 'Item';

  @override
  String get reportFactHeaderValue => 'Value';

  @override
  String get reportFundingDaily => 'Daily Register';

  @override
  String get reportFundingCash => 'Cashbox';

  @override
  String reportFundingShared(String daily, String cash) {
    return 'Split · Daily $daily · Cashbox $cash';
  }

  @override
  String get reportDailyTitle => 'Daily Expense Report';

  @override
  String get reportDailyTotalExpenses => 'Total expenses';

  @override
  String get reportDailyRecordedBalance => 'Recorded total balance';

  @override
  String get reportDailyRemainingCash => 'Remaining cash from daily';

  @override
  String get reportDailyFromDaily => 'From daily register';

  @override
  String get reportDailyTransferredToCashbox =>
      'Deposited from daily to cashbox';

  @override
  String get reportDailyChickenUsed => 'Chickens used';

  @override
  String get reportDailyChickenLeft => 'Chickens remaining';

  @override
  String get reportDailyExpensesSection => 'Daily Register Expenses';

  @override
  String get reportDailyCashExpensesSection => 'Cashbox Expenses';

  @override
  String get reportDailyCashMovementsSection => 'Cashbox Movements for Day';

  @override
  String get reportDailyClosingCashbox => 'Cashbox balance at end of day';

  @override
  String get reportDailyColCategory => 'Category';

  @override
  String get reportDailyColAmount => 'Amount · IQD';

  @override
  String get reportDailyColSource => 'Funding Source';

  @override
  String get reportDailyColNotes => 'Notes';

  @override
  String get reportDailyColTotal => 'Total';

  @override
  String get reportDailyColMovement => 'Movement';

  @override
  String get reportDailyColDetails => 'Details';

  @override
  String reportInvoiceTitle(String number) {
    return 'Invoice $number';
  }

  @override
  String get reportInvoiceSupplier => 'Supplier';

  @override
  String get reportInvoicePhone => 'Phone';

  @override
  String get reportInvoiceTotal => 'Invoice total';

  @override
  String get reportInvoicePaid => 'Paid toward invoice';

  @override
  String get reportInvoiceDue => 'Remaining due';

  @override
  String get reportInvoiceLinesSection => 'Invoice Materials';

  @override
  String get reportInvoiceColMaterial => 'Material';

  @override
  String get reportInvoiceColUnit => 'Unit';

  @override
  String get reportInvoiceColQtyCartonPiece => 'Qty · Carton / Piece';

  @override
  String get reportInvoiceColPriceCartonPiece => 'Price · Carton / Piece';

  @override
  String get reportInvoiceColTotal => 'Total · IQD';

  @override
  String get reportInvoicePaymentsSection => 'Payments for This Invoice';

  @override
  String get reportInvoiceColDate => 'Date';

  @override
  String get reportInvoiceColPaidAmount => 'Paid · IQD';

  @override
  String get reportInvoiceColForInvoice => 'For Invoice';

  @override
  String get reportInvoiceColForDebt => 'For Debt';

  @override
  String get reportInvoiceColSourceNotes => 'Source / Notes';

  @override
  String get reportInvoiceNotes => 'Invoice notes';

  @override
  String get reportInvoiceBalanceBefore => 'Balance before this invoice';

  @override
  String get reportInvoiceDebtAtExport => 'Remaining debt at export';

  @override
  String get reportInvoiceTotalBalanceAtExport =>
      'Total balance owed at export';

  @override
  String reportSaleTitle(String number) {
    return 'Sale Receipt $number';
  }

  @override
  String get reportSaleOrderType => 'Order type';

  @override
  String get reportSaleStatus => 'Status';

  @override
  String get reportSaleStatusVoid => 'Voided';

  @override
  String get reportSaleStatusCompleted => 'Completed';

  @override
  String get reportSaleVoidReason => 'Void reason';

  @override
  String get reportSaleNote => 'Note';

  @override
  String get reportSaleItemsSection => 'Sale Items';

  @override
  String get reportSaleColItem => 'Item';

  @override
  String get reportSaleColUnit => 'Unit';

  @override
  String get reportSaleColQty => 'Qty';

  @override
  String get reportSaleColPrice => 'Price · IQD';

  @override
  String get reportSaleColTotal => 'Total · IQD';

  @override
  String get reportSaleSubtotal => 'Subtotal before discount';

  @override
  String get reportSaleDiscount => 'Discount';

  @override
  String get reportSaleTotal => 'Net sale total';

  @override
  String get reportSaleCashReceived => 'Cash received';

  @override
  String get reportSaleChange => 'Change to customer';

  @override
  String get reportSaleReturnsSection => 'Recorded Returns';

  @override
  String get reportSaleColReturnDate => 'Date';

  @override
  String get reportSaleColReturnReason => 'Reason';

  @override
  String get reportSaleColReturnAmount => 'Returned · IQD';

  @override
  String get reportSaleRemainingAfterReturns => 'Remaining after returns';

  @override
  String get reportSalesSummaryTitle => 'Sales Summary';

  @override
  String get reportSalesSearch => 'Search';

  @override
  String get reportSalesAfterDiscount => 'Sales after discount';

  @override
  String get reportSalesPeriodReturns => 'Returns in period';

  @override
  String get reportSalesNetCollectionNote => 'Net collection, not net profit';

  @override
  String get reportSalesTableTitle => 'Sales';

  @override
  String get reportSalesColInvoice => 'Receipt';

  @override
  String get reportSalesColDateTime => 'Date / Time';

  @override
  String get reportSalesColOrderType => 'Order Type';

  @override
  String get reportSalesColStatus => 'Status';

  @override
  String get reportSalesColTotal => 'Total · IQD';

  @override
  String get reportSalesReturnsTableTitle => 'Returns in Period';

  @override
  String get reportStatementTitle => 'Expense Statement';

  @override
  String get reportStatementSource => 'Source';

  @override
  String get reportStatementRowsTitle => 'Paid Expenses';

  @override
  String get reportStatementColDate => 'Date';

  @override
  String get reportStatementColCategory => 'Category';

  @override
  String get reportStatementColAmount => 'Amount · IQD';

  @override
  String get reportStatementColOrigin => 'Funding Source';

  @override
  String get reportStatementColDetails => 'Details';

  @override
  String get reportCashTitle => 'Cashbox Statement';

  @override
  String get reportCashOpening => 'Period opening';

  @override
  String get reportCashClosing => 'Period closing';

  @override
  String get reportCashKindFilter => 'Movement type';

  @override
  String get reportCashNote =>
      'Balance reflects all sources even when movements are filtered.';

  @override
  String get reportCashTableTitle => 'Cashbox Movements';

  @override
  String get reportCashColBalanceAfter => 'Balance After';

  @override
  String get reportCashTransferFromDaily => 'Transfer from daily';

  @override
  String get reportPaymentTitle => 'Payment Receipt';

  @override
  String get reportPaymentReference => 'Reference';

  @override
  String reportPaymentInvoiceRef(String number) {
    return 'Invoice $number';
  }

  @override
  String get reportPaymentDebtRef => 'Debt settlement';

  @override
  String get reportPaymentAmountPaid => 'Amount paid';

  @override
  String get reportPaymentBalanceAfter => 'Balance after this payment';

  @override
  String get reportPaymentFundingSource => 'Funding source';

  @override
  String get galleryTitle => 'Components & Interaction States';

  @override
  String get gallerySubtitle => 'Development preview · Illustrative data';

  @override
  String get galleryFieldsSection => 'Fields & States';

  @override
  String get galleryAmountLabel => 'Amount · Iraqi Dinar';

  @override
  String get galleryFocusPreview => 'Preview Focus';

  @override
  String get galleryDateLabel => 'Date';

  @override
  String get galleryQuantityLabel => 'Quantity';

  @override
  String get galleryInvalidLabel => 'Invalid value';

  @override
  String get galleryInvalidValue => 'Invalid';

  @override
  String get galleryInvalidError => 'Please review this value';

  @override
  String get gallerySelectLabel => 'Type';

  @override
  String get gallerySelectChoice => 'Option';

  @override
  String get galleryDisabledButton => 'Unavailable';

  @override
  String get galleryStatusSection => 'Saving & Alerts';

  @override
  String get galleryStatusSaving => 'Saving...';

  @override
  String get galleryStatusSaved => 'Saved on this device';

  @override
  String get galleryStatusError => 'Save failed. Please retry.';

  @override
  String get galleryShowToast => 'Show Toast';

  @override
  String get galleryDisplayStatesSection => 'Display States';

  @override
  String get galleryBadgeReady => 'Ready';

  @override
  String get galleryStandardDialog => 'Standard Dialog';

  @override
  String get gallerySampleBody => 'Illustrative data';

  @override
  String get galleryTableDate => 'Date';

  @override
  String get galleryTableDesc => 'Description';

  @override
  String get galleryTableAmount => 'Amount · IQD';

  @override
  String get galleryTableSampleDesc => 'Illustrative entry';

  @override
  String get gallerySearch => 'Search';

  @override
  String get galleryFrom => 'From';

  @override
  String get galleryTo => 'To';

  @override
  String get galleryPagination => 'Page 1 of 2 · 60 results';

  @override
  String get demoSalesStatusBadge => 'Ready for orders';

  @override
  String get demoSalesHeldButton => 'Held Orders · 1';

  @override
  String get demoSalesHeldToast => 'Illustrative held order in session';

  @override
  String get demoSalesRecoveredDraft =>
      'Your unfinished ticket was restored. Check the date and prices before confirming the sale.';

  @override
  String get demoSalesPhotoAttribution => 'Reference photos are illustrative';

  @override
  String get demoSalesBadgeTwoItems => '2 items';

  @override
  String get demoSalesSubtotalLabel => 'Subtotal';

  @override
  String get demoSalesTotalLabel => 'Total';

  @override
  String get demoSalesCurrencyLabel => 'Iraqi Dinar';

  @override
  String get demoSalesToastNotRecorded => 'Preview only · No sale recorded';

  @override
  String demoSalesSelectedToast(String name) {
    return 'Selected $name · Preview';
  }

  @override
  String get demoCatGrills => 'Grills';

  @override
  String get demoCatChicken => 'Chicken';

  @override
  String get demoCatDulaimiya => 'Dulaimiya';

  @override
  String get demoCatSides => 'Sides';

  @override
  String get demoCatDrinks => 'Drinks';

  @override
  String get demoStockBeef => 'In stock 18 · In order 2 pcs';

  @override
  String get demoStockChicken => 'In stock 18 · In order 0 pcs';

  @override
  String get demoStockGrill => 'In stock 19 · In order 0 pcs';

  @override
  String get demoStockRiceChicken => 'In stock 20 · In order 0 pcs';

  @override
  String get demoStockRice => 'In stock 20 · In order 1 pc';

  @override
  String get demoStockAppetizers => 'In stock 20 · In order 0 pcs';

  @override
  String get demoStockWater => 'In stock 2 · In order 0 pcs';

  @override
  String get demoStockCola => 'In stock 20 · In order 0 pcs';

  @override
  String get demoInvoiceSubtitle => 'Illustrative supplier account';

  @override
  String get demoInvoiceToastNotSaved => 'Preview only · No invoice saved';

  @override
  String get demoInvoiceDefaultSupplier => 'Illustrative Supplier';

  @override
  String get demoInvoiceMaterialHint => 'Choose or enter material name';

  @override
  String get demoInvoicePiecePrice => 'Piece price';

  @override
  String get demoInvoiceCartonCount => 'Carton count';

  @override
  String get demoInvoiceCartonPrice => 'Carton price';

  @override
  String get demoInvoiceNoteHint => 'Optional invoice note';

  @override
  String get demoInvoiceTotalLabel => 'Invoice Total · IQD';

  @override
  String get demoInvoicePreviousBalance => 'Previous Balance · IQD';

  @override
  String get probeTitle => 'Technical Probe — Test Data Only';

  @override
  String get probeNote =>
      'Isolated development workspace. These actions use synthetic test files only. Share or print success confirms system handoff, not physical delivery.';

  @override
  String get probeOpenFile => 'Open Synthetic File';

  @override
  String get probeExportFile => 'Export Synthetic File';

  @override
  String get probeWriteReopen => 'Write & Re-read Probe';

  @override
  String get probeReopenAfterRestart => 'Read Saved After Restart';

  @override
  String get probeGeneratePdf => 'Generate Offline PDF';

  @override
  String get probeSharePdf => 'Open Share Sheet';

  @override
  String get probePrintPdf => 'Open Print Dialog';

  @override
  String get probeStatusIdle => 'Ready to test';

  @override
  String get probeStatusRunning => 'Testing...';

  @override
  String get probeStatusSuccess => 'Test complete';

  @override
  String get probeStatusCancelled => 'Selection cancelled';

  @override
  String get probeStatusFailure => 'Test failed. You can retry.';

  @override
  String get probeIsolatedSessionFailed =>
      'Could not start isolated test session';

  @override
  String get portableSelectedBackup => 'the selected backup';

  @override
  String get portableNotSet => 'Not set';

  @override
  String get partiesReverifySave => 'Re-verify Save';

  @override
  String get partiesUnsavedChangesBody =>
      'Your changes have not been saved yet.';

  @override
  String get partiesNotesLabel => 'Notes';

  @override
  String get partiesPdfDelivered => 'PDF handed off.';

  @override
  String get partiesExportCancelled => 'Export cancelled; accounts unchanged.';

  @override
  String get partiesExportFailed =>
      'Export failed. Retry with the same version.';

  @override
  String get partiesExportUnavailable =>
      'Exporting this document is currently unavailable.';

  @override
  String get partiesPurchaseInvoicesTitle => 'Purchase Invoices';

  @override
  String partiesAmountIqd(String amount) {
    return '$amount IQD';
  }

  @override
  String partiesLedgerSignedAmount(String sign, String amount) {
    return '$sign $amount IQD';
  }

  @override
  String get reportActionShare => 'Share';

  @override
  String get reportActionPrint => 'Print';

  @override
  String get reportCashKindManual => 'Manual cashbox entry';

  @override
  String get reportCashKindExpense => 'Expense';

  @override
  String get reportCashKindSupplierPayment => 'Supplier payment';

  @override
  String get reportProbeHeading => 'Isolated technical test — sample data only';

  @override
  String reportProbeSequence(int sequence) {
    return 'Sequence: $sequence';
  }

  @override
  String accountingAmountIqd(String amount) {
    return '$amount IQD';
  }

  @override
  String get dailyCashFromDateLabel => 'From date (YYYY-MM-DD)';

  @override
  String get dailyCashToDateLabel => 'To date (YYYY-MM-DD)';

  @override
  String dailyCashMovementTitle(String type, String amount) {
    return '$type · $amount';
  }

  @override
  String get dayDateReasonLabel => 'Date correction reason';

  @override
  String get transferAvailableNotRecorded => 'Not recorded';

  @override
  String get settingsAboutCurrencyLabel => 'Currency';

  @override
  String get settingsReconcileReopen =>
      'Reopen settings to read the saved state.';

  @override
  String get settingsReconcileFailed =>
      'Could not verify. Your edits are kept here.';

  @override
  String get settingsLanguageSessionOnly =>
      'Your saved language could not be confirmed. This choice applies to this session only.';

  @override
  String get shellUndoLegacySuccess => 'Change undone. The record was kept.';

  @override
  String get shellUndoLegacyFailed =>
      'Could not undo safely. Records and entries are unchanged.';

  @override
  String get shellUndoSessionSuccess =>
      'Change undone. The change history was kept.';

  @override
  String get shellUndoSessionFailed =>
      'Could not undo safely. The record was kept; the change may need a linked correction restored or a re-check.';

  @override
  String get shellUndoVerifyBeforeLeaving =>
      'Finish verifying the undo before leaving this page.';

  @override
  String get uiDemoItemChickenDulaimiya => 'Chicken Dulaimiya';

  @override
  String get uiDemoItemAppetizerPlate => 'Appetizer Plate';

  @override
  String get stockHistoryNoDataTitle => 'No data';

  @override
  String get stockHistoryNoAccountsMessage =>
      'Accounts are not available right now.';

  @override
  String get productErrOperationCancelled => 'Operation cancelled.';

  @override
  String get productNoPhotoStacked => 'No\nphoto';

  @override
  String get productMinStockAlertLabel => 'Alert when stock reaches (minimum)';

  @override
  String get stockMovementNotesOptional => 'Notes (optional)';

  @override
  String salesAmountIqd(String amount) {
    return '$amount IQD';
  }

  @override
  String salesHeldLineSummary(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0 · $date';
  }

  @override
  String salesInventoryLowStockAlert(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items need restocking',
      one: '1 item needs restocking',
    );
    return '$_temp0';
  }

  @override
  String salesHistoryCompletedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count completed sales',
      one: '1 completed sale',
    );
    return '$_temp0';
  }

  @override
  String salesHistoryVoidCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voided sales',
      one: '1 voided sale',
    );
    return '$_temp0';
  }

  @override
  String salesHistoryTotalWithState(String amount, String state) {
    return '$amount IQD · $state';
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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return '$_temp0';
  }

  @override
  String portableReceiptCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count receipts',
      one: '1 receipt',
    );
    return '$_temp0';
  }

  @override
  String portableByteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes',
      one: '1 byte',
    );
    return '$_temp0';
  }
}
