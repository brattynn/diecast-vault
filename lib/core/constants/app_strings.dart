/// Centralized copy for disclaimers and demo-data labeling. Kept in one
/// place so the "this is an estimate, not an appraisal" message stays
/// consistent everywhere it's shown.
class AppStrings {
  AppStrings._();

  static const String appName = 'Diecast Vault';

  static const String pricingDisclaimer =
      'Estimated value only — not an appraisal or guaranteed sale price.';

  static const String pricingDisclaimerLong =
      'All values shown are rough estimates generated from a pricing model. '
      'They are not appraisals and do not guarantee what an item would '
      'actually sell for. Treat them as a starting point, not a fact.';

  static const String mockDataDisclaimer =
      'Demo pricing data — for demonstration purposes only.';

  static const String demoSeedDisclaimer =
      'Sample data — these entries are fictional and included only to '
      'demonstrate the app. Feel free to delete them.';

  static const String barcodeLimitationNotice =
      'Barcode scanning may not uniquely identify every casting or variant. '
      'Always double-check the prefilled details.';

  static const String barcodeNoMatch =
      'No catalog match found for this barcode. The code has been saved — '
      'finish filling in the details manually.';

  static const String manualValuationExplainer =
      'When you enter your own value for an item, it always takes priority '
      'over any automated pricing estimate.';

  static const String ebayPlaceholderExplainer =
      'Live eBay active-listing pricing is a future integration. It will '
      'run through a backend proxy so no marketplace credentials are ever '
      'stored in this app.';

  static const String csvExportDescription =
      'Export your full collection as a CSV file you can open in a '
      'spreadsheet or send to yourself.';

  static const String importPlaceholderDescription =
      'Coming soon — importing a CSV back into your collection is planned '
      'but not yet implemented.';

  static const String appLimitations =
      'Diecast Vault is a proof-of-concept MVP: pricing is demo data by '
      'default, there are no user accounts or cloud sync, and all data '
      'lives only on this device.';
}
