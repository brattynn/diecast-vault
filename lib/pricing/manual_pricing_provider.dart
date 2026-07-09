import '../data/enums/pricing_confidence.dart';
import '../data/enums/pricing_source.dart';
import '../data/models/diecast_vehicle.dart';
import '../data/models/price_estimate.dart';
import 'pricing_provider.dart';

/// Wraps a user-entered valuation (DiecastVehicle.manualValuation) as a
/// PriceEstimate. Whenever a manual valuation is set, PricingRepository
/// prefers this provider over Mock/eBay — the user's own number always
/// wins.
class ManualPricingProvider implements PricingProvider {
  @override
  PricingSource get source => PricingSource.manual;

  @override
  Future<PriceEstimate> getEstimate(DiecastVehicle vehicle) async {
    final value = vehicle.manualValuation;
    if (value == null) {
      throw StateError(
        'ManualPricingProvider called for a vehicle with no manualValuation set.',
      );
    }
    return PriceEstimate(
      itemId: vehicle.id,
      lowEstimate: value,
      averageEstimate: value,
      medianEstimate: value,
      highEstimate: value,
      currency: 'USD',
      source: PricingSource.manual,
      confidence: PricingConfidence.high,
      sampleSize: 0,
      activeListingCount: 0,
      lastUpdated: DateTime.now(),
      notes: 'User-entered valuation.',
    );
  }
}
