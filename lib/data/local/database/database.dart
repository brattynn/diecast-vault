import 'package:drift/drift.dart';

import 'connection/connection.dart';
import 'tables.dart';
import '../daos/vehicle_dao.dart';
import '../daos/photo_dao.dart';
import '../daos/pricing_dao.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [Vehicles, VehiclePhotos, PricingHistoryEntries],
  daos: [VehicleDao, PhotoDao, PricingDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openConnection());

  /// Used by tests to inject an in-memory executor.
  AppDatabase.forExecutor(super.executor);

  @override
  int get schemaVersion => 1;
}
