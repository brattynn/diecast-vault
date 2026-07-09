class AppConstants {
  AppConstants._();

  static const String defaultCurrency = 'USD';
  static const List<String> supportedCurrencies = [
    'USD',
    'CAD',
    'EUR',
    'GBP',
    'AUD',
  ];

  static const String settingsKeyCurrency = 'settings.currency';
  static const String settingsKeyMockPricingMode = 'settings.mockPricingMode';
  static const String settingsKeyBackendUrl = 'settings.backendUrl';

  static const String imagesDirName = 'images';
}
