import 'package:diecast_vault/data/enums/condition.dart';
import 'package:diecast_vault/data/enums/item_format.dart';
import 'package:diecast_vault/data/enums/vehicle_category.dart';
import 'package:diecast_vault/data/local/database/database.dart';
import 'package:diecast_vault/data/models/diecast_vehicle.dart';
import 'package:diecast_vault/repositories/pricing_repository.dart';
import 'package:diecast_vault/repositories/settings_repository.dart';
import 'package:diecast_vault/repositories/vehicle_repository.dart';
import 'package:diecast_vault/services/image_storage_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

DiecastVehicle _vehicle({
  required String id,
  required ItemFormat format,
  required VehicleCategory category,
  required int quantity,
  required double purchasePrice,
}) {
  final now = DateTime.now();
  return DiecastVehicle(
    id: id,
    name: 'Test Car $id',
    releaseYear: 2023,
    series: 'Test Series',
    color: 'Red',
    itemFormat: format,
    condition: Condition.nearMint,
    quantityOwned: quantity,
    category: category,
    purchasePrice: purchasePrice,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  late AppDatabase database;
  late VehicleRepository vehicleRepository;
  late PricingRepository pricingRepository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    database = AppDatabase.forExecutor(NativeDatabase.memory());
    vehicleRepository = VehicleRepository(database, ImageStorageService());
    pricingRepository = PricingRepository(database, SettingsRepository(prefs));
  });

  tearDown(() => database.close());

  test('computeStats aggregates carded/loose counts and purchase cost', () async {
    await vehicleRepository.addVehicle(_vehicle(
      id: 'a',
      format: ItemFormat.carded,
      category: VehicleCategory.mainline,
      quantity: 2,
      purchasePrice: 5.0,
    ));
    await vehicleRepository.addVehicle(_vehicle(
      id: 'b',
      format: ItemFormat.loose,
      category: VehicleCategory.premium,
      quantity: 1,
      purchasePrice: 10.0,
    ));

    final vehicles = await vehicleRepository.getAllVehiclesOnce();
    final stats = await pricingRepository.computeStats(vehicles);

    expect(stats.totalVehicles, 2);
    expect(stats.cardedCount, 1);
    expect(stats.looseCount, 1);
    expect(stats.totalPurchaseCost, 20.0);
    expect(stats.totalEstimatedValue, greaterThan(0));
    expect(
      stats.estimatedGainLoss,
      closeTo(stats.totalEstimatedValue - stats.totalPurchaseCost, 0.001),
    );
  });

  test('computeStats on an empty collection returns the empty stats object', () async {
    final stats = await pricingRepository.computeStats(const []);
    expect(stats.totalVehicles, 0);
    expect(stats.totalEstimatedValue, 0);
  });
}
