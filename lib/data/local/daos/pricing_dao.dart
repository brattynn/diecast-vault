import 'package:drift/drift.dart';

import '../database/database.dart';
import '../database/tables.dart';

part 'pricing_dao.g.dart';

@DriftAccessor(tables: [PricingHistoryEntries])
class PricingDao extends DatabaseAccessor<AppDatabase>
    with _$PricingDaoMixin {
  PricingDao(super.db);

  Stream<List<PricingHistoryRow>> watchHistoryForVehicle(String vehicleId) {
    return (select(pricingHistoryEntries)
          ..where((t) => t.vehicleId.equals(vehicleId))
          ..orderBy([(t) => OrderingTerm.desc(t.recordedAt)]))
        .watch();
  }

  Future<PricingHistoryRow?> getLatestForVehicle(String vehicleId) {
    return (select(pricingHistoryEntries)
          ..where((t) => t.vehicleId.equals(vehicleId))
          ..orderBy([(t) => OrderingTerm.desc(t.recordedAt)])
          ..limit(1))
        .getSingleOrNull();
  }

  /// Latest pricing row per vehicle, for the given set of vehicle ids.
  /// Used by dashboard/collection stats so they don't need N+1 queries.
  Future<Map<String, PricingHistoryRow>> getLatestForVehicles(
    List<String> vehicleIds,
  ) async {
    if (vehicleIds.isEmpty) return {};
    final rows = await (select(pricingHistoryEntries)
          ..where((t) => t.vehicleId.isIn(vehicleIds))
          ..orderBy([(t) => OrderingTerm.desc(t.recordedAt)]))
        .get();
    final latestByVehicle = <String, PricingHistoryRow>{};
    for (final row in rows) {
      latestByVehicle.putIfAbsent(row.vehicleId, () => row);
    }
    return latestByVehicle;
  }

  Future<void> insertEntry(PricingHistoryEntriesCompanion entry) =>
      into(pricingHistoryEntries).insert(entry);
}
