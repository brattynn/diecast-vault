import '../../data/enums/condition.dart';
import '../../data/enums/item_format.dart';
import '../../data/enums/vehicle_category.dart';

/// Demo pricing math shared by [MockPricingProvider]. This is intentionally
/// simple and transparent — it exists to produce plausible-looking demo
/// numbers, not to model any real market.
class PricingMultipliers {
  PricingMultipliers._();

  /// Base "carded near mint" price band (low, high) per category, in the
  /// app's reference currency (USD). Everything else is derived from this
  /// via [conditionMultiplier].
  static const Map<VehicleCategory, (double, double)> categoryBaseBandUsd = {
    VehicleCategory.mainline: (2.0, 6.0),
    VehicleCategory.premium: (10.0, 25.0),
    VehicleCategory.treasureHunt: (15.0, 45.0),
    VehicleCategory.superTreasureHunt: (60.0, 180.0),
    VehicleCategory.rlc: (40.0, 120.0),
    VehicleCategory.custom: (12.0, 40.0),
    VehicleCategory.other: (3.0, 10.0),
  };

  /// Multiplier applied to the base band for a given format + condition
  /// combination. 1.0 == "carded, near mint" (the reference point).
  static double conditionMultiplier(ItemFormat format, Condition condition) {
    if (format == ItemFormat.carded) {
      return switch (condition) {
        Condition.mint => 1.05,
        Condition.nearMint => 1.0,
        Condition.good => 0.8,
        Condition.fair => 0.65,
        Condition.poor => 0.5,
        Condition.damaged => 0.4,
      };
    }
    // Loose items are worth less than their carded equivalent even in
    // top condition, since the packaging/card itself has collector value.
    return switch (condition) {
      Condition.mint => 0.7,
      Condition.nearMint => 0.6,
      Condition.good => 0.45,
      Condition.fair => 0.35,
      Condition.poor => 0.25,
      Condition.damaged => 0.15,
    };
  }
}
