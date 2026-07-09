import 'diecast_vehicle.dart';

/// A vehicle paired with its resolved current estimate, so dashboard lists
/// (recently added / highest value) can render a value without the UI
/// having to re-query pricing per row.
class VehicleValueSummary {
  final DiecastVehicle vehicle;
  final double? estimatedUnitValue;
  final double? estimatedTotalValue;

  const VehicleValueSummary({
    required this.vehicle,
    required this.estimatedUnitValue,
    required this.estimatedTotalValue,
  });
}

class CollectionStats {
  final int totalVehicles;
  final double totalEstimatedValue;
  final int cardedCount;
  final int looseCount;
  final double totalPurchaseCost;
  final double estimatedGainLoss;
  final List<VehicleValueSummary> recentlyAdded;
  final List<VehicleValueSummary> highestValue;

  const CollectionStats({
    required this.totalVehicles,
    required this.totalEstimatedValue,
    required this.cardedCount,
    required this.looseCount,
    required this.totalPurchaseCost,
    required this.estimatedGainLoss,
    required this.recentlyAdded,
    required this.highestValue,
  });

  const CollectionStats.empty()
      : totalVehicles = 0,
        totalEstimatedValue = 0,
        cardedCount = 0,
        looseCount = 0,
        totalPurchaseCost = 0,
        estimatedGainLoss = 0,
        recentlyAdded = const [],
        highestValue = const [];
}
