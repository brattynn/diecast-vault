import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/diecast_vehicle.dart';
import '../data/models/vehicle_photo.dart';
import 'core_providers.dart';

final allVehiclesProvider = StreamProvider<List<DiecastVehicle>>((ref) {
  return ref.watch(vehicleRepositoryProvider).watchAllVehicles();
});

final vehicleByIdProvider =
    StreamProvider.family<DiecastVehicle?, String>((ref, id) {
  return ref.watch(vehicleRepositoryProvider).watchVehicleById(id);
});

final photosForVehicleProvider =
    StreamProvider.family<List<VehiclePhoto>, String>((ref, vehicleId) {
  return ref.watch(photoRepositoryProvider).watchPhotosForVehicle(vehicleId);
});
