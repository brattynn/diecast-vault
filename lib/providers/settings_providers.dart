import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../repositories/settings_repository.dart';
import 'core_providers.dart';

class SettingsState {
  final String currency;
  final bool mockPricingMode;
  final String? backendUrl;

  const SettingsState({
    required this.currency,
    required this.mockPricingMode,
    required this.backendUrl,
  });

  SettingsState copyWith({
    String? currency,
    bool? mockPricingMode,
    String? backendUrl,
    bool clearBackendUrl = false,
  }) {
    return SettingsState(
      currency: currency ?? this.currency,
      mockPricingMode: mockPricingMode ?? this.mockPricingMode,
      backendUrl: clearBackendUrl ? null : (backendUrl ?? this.backendUrl),
    );
  }
}

/// Wraps [SettingsRepository] with reactive state, since SharedPreferences
/// reads on their own don't trigger a Riverpod rebuild when they change.
class SettingsController extends StateNotifier<SettingsState> {
  final SettingsRepository _repository;

  SettingsController(this._repository)
      : super(SettingsState(
          currency: _repository.currency,
          mockPricingMode: _repository.mockPricingMode,
          backendUrl: _repository.backendUrl,
        ));

  Future<void> setCurrency(String currencyCode) async {
    await _repository.setCurrency(currencyCode);
    state = state.copyWith(currency: currencyCode);
  }

  Future<void> setMockPricingMode(bool value) async {
    await _repository.setMockPricingMode(value);
    state = state.copyWith(mockPricingMode: value);
  }

  Future<void> setBackendUrl(String? url) async {
    await _repository.setBackendUrl(url);
    final isEmpty = url == null || url.trim().isEmpty;
    state = state.copyWith(
      backendUrl: isEmpty ? null : url.trim(),
      clearBackendUrl: isEmpty,
    );
  }
}

final settingsControllerProvider =
    StateNotifierProvider<SettingsController, SettingsState>((ref) {
  return SettingsController(ref.watch(settingsRepositoryProvider));
});

final supportedCurrenciesProvider = Provider<List<String>>((ref) {
  return AppConstants.supportedCurrencies;
});
