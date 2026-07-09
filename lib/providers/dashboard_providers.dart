import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/collection_stats.dart';
import 'core_providers.dart';
import 'vehicle_providers.dart';

final collectionStatsProvider = FutureProvider<CollectionStats>((ref) async {
  final vehicles = await ref.watch(allVehiclesProvider.future);
  final pricingRepository = ref.watch(pricingRepositoryProvider);
  return pricingRepository.computeStats(vehicles);
});
