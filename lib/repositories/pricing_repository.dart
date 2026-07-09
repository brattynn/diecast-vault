import 'package:drift/drift.dart';

import '../core/utils/id_generator.dart';
import '../data/enums/item_format.dart';
import '../data/enums/pricing_confidence.dart';
import '../data/enums/pricing_source.dart';
import '../data/local/database/database.dart';
import '../data/models/collection_stats.dart';
import '../data/models/diecast_vehicle.dart';
import '../data/models/pricing_history_entry.dart';
import '../pricing/ebay_active_listings_pricing_provider.dart';
import '../pricing/manual_pricing_provider.dart';
import '../pricing/mock_pricing_provider.dart';
import '../pricing/pricing_provider.dart';
import 'settings_repository.dart';

/// Chooses the right [PricingProvider] for a vehicle, persists results as
/// [PricingHistoryEntry] rows, and derives collection-wide [CollectionStats].
///
/// Selection rule: a manual valuation always wins; otherwise Mock Pricing
/// Mode (Settings, default on) picks the offline demo provider; otherwise
/// the eBay placeholder is used (which itself requires a configured backend
/// URL and will throw if unreachable — see EbayActiveListingsPricingProvider).
class PricingRepository {
  final AppDatabase _db;
  final SettingsRepository _settingsRepository;
  final PricingProvider _mockProvider;
  final PricingProvider _manualProvider;
  final PricingProvider _ebayProvider;

  PricingRepository(
    this._db,
    this._settingsRepository, {
    PricingProvider? mockProvider,
    PricingProvider? manualProvider,
    PricingProvider? ebayProvider,
  })  : _mockProvider = mockProvider ?? MockPricingProvider(),
        _manualProvider = manualProvider ?? ManualPricingProvider(),
        _ebayProvider = ebayProvider ??
            EbayActiveListingsPricingProvider(_settingsRepository);

  PricingProvider selectProviderFor(DiecastVehicle vehicle) {
    if (vehicle.manualValuation != null) return _manualProvider;
    if (_settingsRepository.mockPricingMode) return _mockProvider;
    return _ebayProvider;
  }

  Stream<PricingHistoryEntry?> watchLatestEstimate(String vehicleId) {
    return _db.pricingDao
        .watchHistoryForVehicle(vehicleId)
        .map((rows) => rows.isEmpty ? null : _toModel(rows.first));
  }

  Stream<List<PricingHistoryEntry>> watchHistory(String vehicleId) {
    return _db.pricingDao
        .watchHistoryForVehicle(vehicleId)
        .map((rows) => rows.map(_toModel).toList());
  }

  Future<PricingHistoryEntry?> getLatestEstimate(String vehicleId) async {
    final row = await _db.pricingDao.getLatestForVehicle(vehicleId);
    return row == null ? null : _toModel(row);
  }

  /// Runs the appropriate provider and stores the result as a new history
  /// row. Called explicitly from the "Refresh price" action, and internally
  /// the first time a vehicle's value is needed.
  Future<PricingHistoryEntry> refreshEstimate(DiecastVehicle vehicle) async {
    final provider = selectProviderFor(vehicle);
    final estimate = await provider.getEstimate(vehicle);
    final id = generateId();

    await _db.pricingDao.insertEntry(
      PricingHistoryEntriesCompanion.insert(
        id: id,
        vehicleId: vehicle.id,
        lowEstimate: estimate.lowEstimate,
        averageEstimate: estimate.averageEstimate,
        medianEstimate: estimate.medianEstimate,
        highEstimate: estimate.highEstimate,
        currency: estimate.currency,
        source: estimate.source.name,
        confidence: estimate.confidence.name,
        sampleSize: estimate.sampleSize,
        activeListingCount: estimate.activeListingCount,
        notes: Value(estimate.notes),
        recordedAt: estimate.lastUpdated,
      ),
    );

    return PricingHistoryEntry(
      id: id,
      vehicleId: vehicle.id,
      lowEstimate: estimate.lowEstimate,
      averageEstimate: estimate.averageEstimate,
      medianEstimate: estimate.medianEstimate,
      highEstimate: estimate.highEstimate,
      currency: estimate.currency,
      source: estimate.source,
      confidence: estimate.confidence,
      sampleSize: estimate.sampleSize,
      activeListingCount: estimate.activeListingCount,
      notes: estimate.notes,
      recordedAt: estimate.lastUpdated,
    );
  }

  /// Returns the vehicle's most recent estimate, computing (and persisting)
  /// one for the first time if it doesn't have any pricing history yet.
  Future<PricingHistoryEntry> getOrComputeCurrentEstimate(
    DiecastVehicle vehicle,
  ) async {
    final existing = await getLatestEstimate(vehicle.id);
    if (existing != null) return existing;
    return refreshEstimate(vehicle);
  }

  /// Collection-wide stats for the dashboard. Uses each vehicle's median
  /// estimate (a manual valuation is already low=avg=median=high) as "the"
  /// estimated value, matching the eBay-provider guidance to prefer a
  /// median over a raw average to reduce outlier sensitivity.
  Future<CollectionStats> computeStats(List<DiecastVehicle> vehicles) async {
    if (vehicles.isEmpty) return const CollectionStats.empty();

    final entries = await Future.wait(
      vehicles.map(getOrComputeCurrentEstimate),
    );

    double totalEstimatedValue = 0;
    double totalPurchaseCost = 0;
    int cardedCount = 0;
    int looseCount = 0;
    final summaries = <VehicleValueSummary>[];

    for (var i = 0; i < vehicles.length; i++) {
      final vehicle = vehicles[i];
      final entry = entries[i];
      final unitValue = entry.medianEstimate;
      final totalValue = unitValue * vehicle.quantityOwned;

      totalEstimatedValue += totalValue;
      totalPurchaseCost += (vehicle.purchasePrice ?? 0) * vehicle.quantityOwned;
      if (vehicle.itemFormat == ItemFormat.carded) {
        cardedCount++;
      } else {
        looseCount++;
      }

      summaries.add(VehicleValueSummary(
        vehicle: vehicle,
        estimatedUnitValue: unitValue,
        estimatedTotalValue: totalValue,
      ));
    }

    final recentlyAdded = [...summaries]
      ..sort((a, b) => b.vehicle.createdAt.compareTo(a.vehicle.createdAt));
    final highestValue = [...summaries]
      ..sort((a, b) => (b.estimatedTotalValue ?? 0)
          .compareTo(a.estimatedTotalValue ?? 0));

    return CollectionStats(
      totalVehicles: vehicles.length,
      totalEstimatedValue: totalEstimatedValue,
      cardedCount: cardedCount,
      looseCount: looseCount,
      totalPurchaseCost: totalPurchaseCost,
      estimatedGainLoss: totalEstimatedValue - totalPurchaseCost,
      recentlyAdded: recentlyAdded.take(5).toList(),
      highestValue: highestValue.take(5).toList(),
    );
  }

  PricingHistoryEntry _toModel(PricingHistoryRow row) => PricingHistoryEntry(
        id: row.id,
        vehicleId: row.vehicleId,
        lowEstimate: row.lowEstimate,
        averageEstimate: row.averageEstimate,
        medianEstimate: row.medianEstimate,
        highEstimate: row.highEstimate,
        currency: row.currency,
        source: PricingSource.values.byName(row.source),
        confidence: PricingConfidence.values.byName(row.confidence),
        sampleSize: row.sampleSize,
        activeListingCount: row.activeListingCount,
        notes: row.notes,
        recordedAt: row.recordedAt,
      );
}
