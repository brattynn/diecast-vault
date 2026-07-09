import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/pricing_history_entry.dart';
import 'core_providers.dart';
import 'vehicle_providers.dart';

final latestEstimateProvider =
    StreamProvider.family<PricingHistoryEntry?, String>((ref, vehicleId) {
  return ref.watch(pricingRepositoryProvider).watchLatestEstimate(vehicleId);
});

final pricingHistoryProvider =
    StreamProvider.family<List<PricingHistoryEntry>, String>((ref, vehicleId) {
  return ref.watch(pricingRepositoryProvider).watchHistory(vehicleId);
});

/// Ensures every vehicle in the collection has at least one persisted
/// pricing estimate (computing one the first time) and returns a map keyed
/// by vehicle id. Used anywhere multiple vehicles' values are shown at once
/// (dashboard, collection list, CSV export) to avoid N+1 rebuilds.
final latestEstimatesMapProvider =
    FutureProvider<Map<String, PricingHistoryEntry>>((ref) async {
  final vehicles = await ref.watch(allVehiclesProvider.future);
  final pricingRepository = ref.watch(pricingRepositoryProvider);
  final result = <String, PricingHistoryEntry>{};
  for (final vehicle in vehicles) {
    result[vehicle.id] = await pricingRepository.getOrComputeCurrentEstimate(
      vehicle,
    );
  }
  return result;
});
