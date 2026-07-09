enum VehicleCategory {
  mainline,
  premium,
  treasureHunt,
  superTreasureHunt,
  rlc,
  custom,
  other,
}

extension VehicleCategoryLabel on VehicleCategory {
  String get label => switch (this) {
        VehicleCategory.mainline => 'Mainline',
        VehicleCategory.premium => 'Premium',
        VehicleCategory.treasureHunt => 'Treasure Hunt',
        VehicleCategory.superTreasureHunt => 'Super Treasure Hunt',
        VehicleCategory.rlc => 'RLC',
        VehicleCategory.custom => 'Custom',
        VehicleCategory.other => 'Other',
      };
}
