import 'package:drift/drift.dart';

import '../core/utils/id_generator.dart';
import '../data/local/database/database.dart';
import '../data/models/vehicle_photo.dart';
import '../services/image_storage_service.dart';

/// Links picked image files to a vehicle. Actual file copying/deletion is
/// delegated to [ImageStorageService]; this repository only tracks the
/// resulting paths + ordering in the database.
class PhotoRepository {
  final AppDatabase _db;
  final ImageStorageService _imageStorageService;

  PhotoRepository(this._db, this._imageStorageService);

  Stream<List<VehiclePhoto>> watchPhotosForVehicle(String vehicleId) {
    return _db.photoDao.watchPhotosForVehicle(vehicleId).map(
          (rows) => rows.map(_toModel).toList(),
        );
  }

  /// Copies [sourcePath] into local storage and adds it as the last photo
  /// for [vehicleId].
  Future<void> addPhotoFromPickedFile(
    String vehicleId,
    String sourcePath,
  ) async {
    final existing = await _db.photoDao.getPhotosForVehicle(vehicleId);
    final storedPath = await _imageStorageService.storeImage(
      vehicleId: vehicleId,
      sourcePath: sourcePath,
    );
    await _db.photoDao.insertPhoto(
      VehiclePhotosCompanion.insert(
        id: generateId(),
        vehicleId: vehicleId,
        filePath: storedPath,
        sortOrder: Value(existing.length),
      ),
    );
  }

  Future<void> removePhoto(VehiclePhoto photo) async {
    await _db.photoDao.deletePhoto(photo.id);
    await _imageStorageService.deleteImage(photo.filePath);
  }

  Future<void> reorderPhotos(List<VehiclePhoto> orderedPhotos) async {
    await _db.photoDao.reorderPhotos(orderedPhotos
        .map((p) => VehiclePhotoRow(
              id: p.id,
              vehicleId: p.vehicleId,
              filePath: p.filePath,
              sortOrder: p.sortOrder,
            ))
        .toList());
  }

  VehiclePhoto _toModel(VehiclePhotoRow row) => VehiclePhoto(
        id: row.id,
        vehicleId: row.vehicleId,
        filePath: row.filePath,
        sortOrder: row.sortOrder,
      );
}
