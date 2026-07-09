import 'package:drift/drift.dart';

import '../database/database.dart';
import '../database/tables.dart';

part 'photo_dao.g.dart';

@DriftAccessor(tables: [VehiclePhotos])
class PhotoDao extends DatabaseAccessor<AppDatabase> with _$PhotoDaoMixin {
  PhotoDao(super.db);

  Stream<List<VehiclePhotoRow>> watchPhotosForVehicle(String vehicleId) {
    return (select(vehiclePhotos)
          ..where((t) => t.vehicleId.equals(vehicleId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .watch();
  }

  Future<List<VehiclePhotoRow>> getPhotosForVehicle(String vehicleId) {
    return (select(vehiclePhotos)
          ..where((t) => t.vehicleId.equals(vehicleId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }

  Future<Map<String, List<VehiclePhotoRow>>> getPhotosForVehicles(
    List<String> vehicleIds,
  ) async {
    if (vehicleIds.isEmpty) return {};
    final rows = await (select(vehiclePhotos)
          ..where((t) => t.vehicleId.isIn(vehicleIds))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    final grouped = <String, List<VehiclePhotoRow>>{};
    for (final row in rows) {
      grouped.putIfAbsent(row.vehicleId, () => []).add(row);
    }
    return grouped;
  }

  Future<void> insertPhoto(VehiclePhotosCompanion entry) =>
      into(vehiclePhotos).insert(entry);

  Future<int> deletePhoto(String id) =>
      (delete(vehiclePhotos)..where((t) => t.id.equals(id))).go();

  Future<void> reorderPhotos(List<VehiclePhotoRow> orderedPhotos) async {
    await batch((b) {
      for (var i = 0; i < orderedPhotos.length; i++) {
        b.update(
          vehiclePhotos,
          VehiclePhotosCompanion(sortOrder: Value(i)),
          where: (t) => t.id.equals(orderedPhotos[i].id),
        );
      }
    });
  }
}
