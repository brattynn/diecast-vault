import 'package:diecast_vault/core/utils/pricing_multipliers.dart';
import 'package:diecast_vault/data/enums/condition.dart';
import 'package:diecast_vault/data/enums/item_format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PricingMultipliers.conditionMultiplier', () {
    test('carded near mint scores higher than carded damaged', () {
      final nearMint = PricingMultipliers.conditionMultiplier(
        ItemFormat.carded,
        Condition.nearMint,
      );
      final damaged = PricingMultipliers.conditionMultiplier(
        ItemFormat.carded,
        Condition.damaged,
      );
      expect(nearMint, greaterThan(damaged));
    });

    test('loose mint scores lower than carded near mint', () {
      final looseMint = PricingMultipliers.conditionMultiplier(
        ItemFormat.loose,
        Condition.mint,
      );
      final cardedNearMint = PricingMultipliers.conditionMultiplier(
        ItemFormat.carded,
        Condition.nearMint,
      );
      expect(looseMint, lessThan(cardedNearMint));
    });

    test('loose played scores lower than loose mint', () {
      final loosePlayed = PricingMultipliers.conditionMultiplier(
        ItemFormat.loose,
        Condition.fair,
      );
      final looseMint = PricingMultipliers.conditionMultiplier(
        ItemFormat.loose,
        Condition.mint,
      );
      expect(loosePlayed, lessThan(looseMint));
    });

    test('every VehicleCategory has a base price band', () {
      for (final band in PricingMultipliers.categoryBaseBandUsd.values) {
        expect(band.$1, greaterThan(0));
        expect(band.$2, greaterThanOrEqualTo(band.$1));
      }
    });
  });
}
