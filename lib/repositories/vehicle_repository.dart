import 'package:drift/drift.dart';

import '../core/utils/id_generator.dart';
import '../data/enums/condition.dart';
import '../data/enums/item_format.dart';
import '../data/enums/vehicle_category.dart';
import '../data/local/database/database.dart';
import '../data/models/diecast_vehicle.dart';
import '../data/models/vehicle_photo.dart';
import '../services/image_storage_service.dart';

/// CRUD access to vehicles, translating between Drift's generated
/// [VehicleRow]/[VehiclePhotoRow] and the plain [DiecastVehicle]/
/// [VehiclePhoto] domain models used everywhere else in the app.
///
/// Deliberately knows nothing about pricing — see PricingRepository for
/// estimate/valuation concerns.
class VehicleRepository {
  final AppDatabase _db;
  final ImageStorageService _imageStorageService;

  VehicleRepository(this._db, this._imageStorageService);

  Stream<List<DiecastVehicle>> watchAllVehicles() {
    return _db.vehicleDao.watchAllVehicles().asyncMap(_attachPhotos);
  }

  Future<List<DiecastVehicle>> getAllVehiclesOnce() async {
    final rows = await _db.vehicleDao.getAllVehiclesOnce();
    return _attachPhotos(rows);
  }

  Future<DiecastVehicle?> getVehicleById(String id) async {
    final row = await _db.vehicleDao.getVehicleById(id);
    if (row == null) return null;
    final photos = await _db.photoDao.getPhotosForVehicle(id);
    return _toModel(row, photos);
  }

  Stream<DiecastVehicle?> watchVehicleById(String id) {
    return _db.vehicleDao.watchVehicleById(id).asyncMap((row) async {
      if (row == null) return null;
      final photos = await _db.photoDao.getPhotosForVehicle(id);
      return _toModel(row, photos);
    });
  }

  Future<DiecastVehicle?> getVehicleByBarcode(String barcode) async {
    final row = await _db.vehicleDao.getVehicleByBarcode(barcode);
    if (row == null) return null;
    final photos = await _db.photoDao.getPhotosForVehicle(row.id);
    return _toModel(row, photos);
  }

  Future<String> addVehicle(DiecastVehicle vehicle) async {
    final id = vehicle.id.isEmpty ? generateId() : vehicle.id;
    await _db.vehicleDao.insertVehicle(_toCompanion(vehicle, id: id));
    return id;
  }

  Future<void> updateVehicle(DiecastVehicle vehicle) async {
    await _db.vehicleDao.updateVehicle(
      _toCompanion(vehicle, id: vehicle.id, forUpdate: true),
    );
  }

  /// Deletes a vehicle, its DB-tracked photos (cascade), pricing history
  /// (cascade), and the actual image files on disk (which the DB cascade
  /// can't reach).
  Future<void> deleteVehicle(String id) async {
    final photos = await _db.photoDao.getPhotosForVehicle(id);
    for (final photo in photos) {
      await _imageStorageService.deleteImage(photo.filePath);
    }
    await _db.vehicleDao.deleteVehicle(id);
  }

  Future<List<DiecastVehicle>> _attachPhotos(List<VehicleRow> rows) async {
    final photosByVehicle = await _db.photoDao.getPhotosForVehicles(
      rows.map((r) => r.id).toList(),
    );
    return rows
        .map((row) => _toModel(row, photosByVehicle[row.id] ?? const []))
        .toList();
  }

  DiecastVehicle _toModel(VehicleRow row, List<VehiclePhotoRow> photoRows) {
    return DiecastVehicle(
      id: row.id,
      name: row.name,
      releaseYear: row.releaseYear,
      series: row.series,
      color: row.color,
      itemFormat: ItemFormat.values.byName(row.itemFormat),
      condition: Condition.values.byName(row.condition),
      quantityOwned: row.quantityOwned,
      manufacturerRepresented: row.manufacturerRepresented,
      scale: row.scale,
      toyNumber: row.toyNumber,
      collectorNumber: row.collectorNumber,
      upcBarcode: row.upcBarcode,
      baseCode: row.baseCode,
      wheelType: row.wheelType,
      category: VehicleCategory.values.byName(row.category),
      purchasePrice: row.purchasePrice,
      purchaseDate: row.purchaseDate,
      storageLocation: row.storageLocation,
      notes: row.notes,
      isFavorite: row.isFavorite,
      manualValuation: row.manualValuation,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      photos: photoRows
          .map((p) => VehiclePhoto(
                id: p.id,
                vehicleId: p.vehicleId,
                filePath: p.filePath,
                sortOrder: p.sortOrder,
              ))
          .toList(),
    );
  }

  VehiclesCompanion _toCompanion(
    DiecastVehicle vehicle, {
    required String id,
    bool forUpdate = false,
  }) {
    final now = DateTime.now();
    return VehiclesCompanion(
      id: Value(id),
      name: Value(vehicle.name),
      releaseYear: Value(vehicle.releaseYear),
      series: Value(vehicle.series),
      color: Value(vehicle.color),
      itemFormat: Value(vehicle.itemFormat.name),
      condition: Value(vehicle.condition.name),
      quantityOwned: Value(vehicle.quantityOwned),
      manufacturerRepresented: Value(vehicle.manufacturerRepresented),
      scale: Value(vehicle.scale),
      toyNumber: Value(vehicle.toyNumber),
      collectorNumber: Value(vehicle.collectorNumber),
      upcBarcode: Value(vehicle.upcBarcode),
      baseCode: Value(vehicle.baseCode),
      wheelType: Value(vehicle.wheelType),
      category: Value(vehicle.category.name),
      purchasePrice: Value(vehicle.purchasePrice),
      purchaseDate: Value(vehicle.purchaseDate),
      storageLocation: Value(vehicle.storageLocation),
      notes: Value(vehicle.notes),
      isFavorite: Value(vehicle.isFavorite),
      manualValuation: Value(vehicle.manualValuation),
      createdAt: Value(forUpdate ? vehicle.createdAt : now),
      updatedAt: Value(now),
    );
  }
}
