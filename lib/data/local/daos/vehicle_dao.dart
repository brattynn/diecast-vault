import 'package:drift/drift.dart';

import '../database/database.dart';
import '../database/tables.dart';

part 'vehicle_dao.g.dart';

@DriftAccessor(tables: [Vehicles])
class VehicleDao extends DatabaseAccessor<AppDatabase> with _$VehicleDaoMixin {
  VehicleDao(super.db);

  Future<int> countVehicles() async {
    final countExp = vehicles.id.count();
    final query = selectOnly(vehicles)..addColumns([countExp]);
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  Stream<List<VehicleRow>> watchAllVehicles() => select(vehicles).watch();

  Future<List<VehicleRow>> getAllVehiclesOnce() => select(vehicles).get();

  Stream<VehicleRow?> watchVehicleById(String id) {
    return (select(vehicles)..where((t) => t.id.equals(id)))
        .watchSingleOrNull();
  }

  Future<VehicleRow?> getVehicleById(String id) {
    return (select(vehicles)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<VehicleRow?> getVehicleByBarcode(String barcode) {
    return (select(vehicles)..where((t) => t.upcBarcode.equals(barcode)))
        .getSingleOrNull();
  }

  Future<void> insertVehicle(VehiclesCompanion entry) =>
      into(vehicles).insert(entry);

  Future<bool> updateVehicle(VehiclesCompanion entry) =>
      update(vehicles).replace(entry);

  Future<int> deleteVehicle(String id) =>
      (delete(vehicles)..where((t) => t.id.equals(id))).go();
}
