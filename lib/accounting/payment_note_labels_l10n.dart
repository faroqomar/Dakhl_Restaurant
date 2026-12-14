import '../l10n/l10n.dart';
import 'daily_cash_queries.dart';

/// Localized [PaymentNoteLabels] for derived supplier-payment rows. Only the
/// generated display note changes; stored supplier names and notes are copied
/// unchanged.
PaymentNoteLabels paymentNoteLabels(AppLocalizations l10n) => PaymentNoteLabels(
  defaultSupplier: l10n.dailyDefaultSupplierName,
  debt: l10n.dailyPaymentNoteDebt,
  invoice: l10n.dailyPaymentNoteInvoice,
  invoiceDebt: l10n.dailyPaymentNoteInvoiceDebt,
  line: l10n.dailyPaymentNoteLine,
);
