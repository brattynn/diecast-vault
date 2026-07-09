import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/local/database/database.dart';
import '../repositories/photo_repository.dart';
import '../repositories/pricing_repository.dart';
import '../repositories/settings_repository.dart';
import '../repositories/vehicle_repository.dart';
import '../services/barcode_lookup_service.dart';
import '../services/csv_export_service.dart';
import '../services/image_storage_service.dart';

/// Overridden in main.dart with a real instance obtained via
/// `SharedPreferences.getInstance()` before the app is run.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final imageStorageServiceProvider = Provider<ImageStorageService>((ref) {
  return ImageStorageService();
});

final csvExportServiceProvider = Provider<CsvExportService>((ref) {
  return CsvExportService();
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(sharedPreferencesProvider));
});

final vehicleRepositoryProvider = Provider<VehicleRepository>((ref) {
  return VehicleRepository(
    ref.watch(databaseProvider),
    ref.watch(imageStorageServiceProvider),
  );
});

final photoRepositoryProvider = Provider<PhotoRepository>((ref) {
  return PhotoRepository(
    ref.watch(databaseProvider),
    ref.watch(imageStorageServiceProvider),
  );
});

final pricingRepositoryProvider = Provider<PricingRepository>((ref) {
  return PricingRepository(
    ref.watch(databaseProvider),
    ref.watch(settingsRepositoryProvider),
  );
});

final barcodeLookupServiceProvider = Provider<BarcodeLookupService>((ref) {
  return BarcodeLookupService(ref.watch(vehicleRepositoryProvider));
});
