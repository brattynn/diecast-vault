import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

/// Thin wrapper over SharedPreferences for scalar app config. This is
/// deliberately separate from the Drift database — settings aren't
/// collection data.
class SettingsRepository {
  final SharedPreferences _prefs;

  SettingsRepository(this._prefs);

  String get currency =>
      _prefs.getString(AppConstants.settingsKeyCurrency) ??
      AppConstants.defaultCurrency;

  Future<void> setCurrency(String currencyCode) =>
      _prefs.setString(AppConstants.settingsKeyCurrency, currencyCode);

  /// When true (the default), pricing uses [MockPricingProvider] instead of
  /// the real (placeholder) eBay-backed provider.
  bool get mockPricingMode =>
      _prefs.getBool(AppConstants.settingsKeyMockPricingMode) ?? true;

  Future<void> setMockPricingMode(bool value) =>
      _prefs.setBool(AppConstants.settingsKeyMockPricingMode, value);

  /// URL of the (future) Cloudflare Worker pricing proxy. Null/empty means
  /// the eBay placeholder provider has nothing to call.
  String? get backendUrl => _prefs.getString(AppConstants.settingsKeyBackendUrl);

  Future<void> setBackendUrl(String? url) {
    if (url == null || url.trim().isEmpty) {
      return _prefs.remove(AppConstants.settingsKeyBackendUrl);
    }
    return _prefs.setString(AppConstants.settingsKeyBackendUrl, url.trim());
  }
}
