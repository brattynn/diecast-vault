import '../core/utils/pricing_multipliers.dart';
import '../data/enums/pricing_confidence.dart';
import '../data/enums/pricing_source.dart';
import '../data/models/diecast_vehicle.dart';
import '../data/models/price_estimate.dart';
import 'pricing_provider.dart';

/// Offline demo pricing. Produces plausible-looking (but entirely made up)
/// estimates from the vehicle's category, condition, and carded/loose
/// status — see PricingMultipliers for the underlying table. This is the
/// default provider for the MVP so the app is fully usable without any
/// backend or credentials.
class MockPricingProvider implements PricingProvider {
  @override
  PricingSource get source => PricingSource.mock;

  @override
  Future<PriceEstimate> getEstimate(DiecastVehicle vehicle) async {
    final band = PricingMultipliers.categoryBaseBandUsd[vehicle.category]!;
    final multiplier = PricingMultipliers.conditionMultiplier(
      vehicle.itemFormat,
      vehicle.condition,
    );

    final low = band.$1 * multiplier;
    final high = band.$2 * multiplier;
    final median = (low + high) / 2;

    // Small deterministic jitter (seeded from the vehicle id) so tapping
    // "Refresh" doesn't return a bit-for-bit identical number every time,
    // without pretending this is a live market feed.
    final jitter = _deterministicJitter(vehicle.id);
    final average = median * (1 + jitter);

    final sampleSize = 8 + (vehicle.id.hashCode.abs() % 35);
    final activeListingCount = (sampleSize * 0.6).round() + 1;

    return PriceEstimate(
      itemId: vehicle.id,
      lowEstimate: _round(low),
      averageEstimate: _round(average),
      medianEstimate: _round(median),
      highEstimate: _round(high),
      currency: 'USD',
      source: PricingSource.mock,
      confidence: PricingConfidence.medium,
      sampleSize: sampleSize,
      activeListingCount: activeListingCount,
      lastUpdated: DateTime.now(),
      notes: 'Demo estimate — not real market data.',
    );
  }

  double _deterministicJitter(String id) {
    final h = id.hashCode.abs();
    return ((h % 1000) / 1000.0 - 0.5) * 0.12; // +/- 6%
  }

  double _round(double value) => double.parse(value.toStringAsFixed(2));
}
