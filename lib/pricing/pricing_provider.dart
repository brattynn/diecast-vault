import '../data/enums/pricing_source.dart';
import '../data/models/diecast_vehicle.dart';
import '../data/models/price_estimate.dart';

/// A source of pricing estimates for a vehicle. Implementations must never
/// claim to be an appraisal — every estimate is just that, an estimate.
abstract class PricingProvider {
  PricingSource get source;

  Future<PriceEstimate> getEstimate(DiecastVehicle vehicle);
}
