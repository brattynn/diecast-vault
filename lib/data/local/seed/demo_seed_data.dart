import 'package:drift/drift.dart';

import '../../../core/utils/id_generator.dart';
import '../../enums/condition.dart';
import '../../enums/item_format.dart';
import '../../enums/vehicle_category.dart';
import '../database/database.dart';

/// A single reference entry in the small, fictional demo catalog.
///
/// This is NOT a real Hot Wheels database — it exists purely so the app has
/// something to seed the collection with on first launch and something for
/// barcode scanning to match against in a demo. Every entry here is made up.
class DemoCatalogEntry {
  final String name;
  final int releaseYear;
  final String series;
  final String color;
  final ItemFormat itemFormat;
  final Condition condition;
  final VehicleCategory category;
  final String scale;
  final String? toyNumber;
  final String? collectorNumber;
  final String upcBarcode;
  final String? baseCode;
  final String? wheelType;
  final double suggestedPurchasePrice;

  const DemoCatalogEntry({
    required this.name,
    required this.releaseYear,
    required this.series,
    required this.color,
    required this.itemFormat,
    required this.condition,
    required this.category,
    required this.scale,
    this.toyNumber,
    this.collectorNumber,
    required this.upcBarcode,
    this.baseCode,
    this.wheelType,
    required this.suggestedPurchasePrice,
  });
}

/// Fictional demo/sample catalog. Do not treat this as authoritative Hot
/// Wheels data — it's a small made-up set used only to demonstrate the app.
const List<DemoCatalogEntry> kDemoCatalog = [
  DemoCatalogEntry(
    name: 'Red Street Racer',
    releaseYear: 2023,
    series: 'HW Speed Graphics',
    color: 'Red',
    itemFormat: ItemFormat.carded,
    condition: Condition.nearMint,
    category: VehicleCategory.mainline,
    scale: '1:64',
    toyNumber: 'DV-001',
    collectorNumber: '12/250',
    upcBarcode: '000000000101',
    baseCode: 'MC1 2023 MALAYSIA',
    wheelType: 'PR5',
    suggestedPurchasePrice: 1.29,
  ),
  DemoCatalogEntry(
    name: 'Blue Muscle Coupe',
    releaseYear: 2022,
    series: 'HW Muscle Mania',
    color: 'Blue',
    itemFormat: ItemFormat.carded,
    condition: Condition.mint,
    category: VehicleCategory.mainline,
    scale: '1:64',
    toyNumber: 'DV-002',
    collectorNumber: '45/250',
    upcBarcode: '000000000102',
    baseCode: 'MC2 2022 THAILAND',
    wheelType: '5-Spoke',
    suggestedPurchasePrice: 1.49,
  ),
  DemoCatalogEntry(
    name: 'Retro Delivery Van',
    releaseYear: 2021,
    series: 'HW City Works',
    color: 'White / Orange',
    itemFormat: ItemFormat.loose,
    condition: Condition.good,
    category: VehicleCategory.mainline,
    scale: '1:64',
    toyNumber: 'DV-003',
    collectorNumber: '88/250',
    upcBarcode: '000000000103',
    wheelType: 'Real Riders',
    suggestedPurchasePrice: 3.0,
  ),
  DemoCatalogEntry(
    name: 'Chrome Track Beast',
    releaseYear: 2024,
    series: 'HW Chrome Series',
    color: 'Chrome Silver',
    itemFormat: ItemFormat.carded,
    condition: Condition.nearMint,
    category: VehicleCategory.premium,
    scale: '1:64',
    toyNumber: 'DV-004',
    collectorNumber: '3/10',
    upcBarcode: '000000000104',
    baseCode: 'MC3 2024 VIETNAM',
    wheelType: 'Real Riders',
    suggestedPurchasePrice: 14.99,
  ),
  DemoCatalogEntry(
    name: 'Treasure Hunt Demo Coupe',
    releaseYear: 2023,
    series: 'HW Treasure Hunts',
    color: 'Green Spectraflame',
    itemFormat: ItemFormat.carded,
    condition: Condition.mint,
    category: VehicleCategory.treasureHunt,
    scale: '1:64',
    toyNumber: 'DV-005',
    collectorNumber: '7/15',
    upcBarcode: '000000000105',
    baseCode: 'MC4 2023 MALAYSIA',
    wheelType: 'Real Riders',
    suggestedPurchasePrice: 6.0,
  ),
  // The following entries are intentionally left out of the seeded
  // collection (see seedDatabaseIfEmpty) so that scanning their barcode in
  // a fresh install demonstrates a "demo catalog match, not yet owned" flow.
  DemoCatalogEntry(
    name: 'Desert Rally Truck',
    releaseYear: 2020,
    series: 'HW Off-Road',
    color: 'Tan / Black',
    itemFormat: ItemFormat.loose,
    condition: Condition.fair,
    category: VehicleCategory.mainline,
    scale: '1:64',
    toyNumber: 'DV-006',
    collectorNumber: '150/250',
    upcBarcode: '000000000106',
    wheelType: 'Off-Road',
    suggestedPurchasePrice: 2.5,
  ),
  DemoCatalogEntry(
    name: 'RLC Vault Special',
    releaseYear: 2022,
    series: 'Red Line Club',
    color: 'Gunmetal',
    itemFormat: ItemFormat.carded,
    condition: Condition.nearMint,
    category: VehicleCategory.rlc,
    scale: '1:64',
    toyNumber: 'DV-007',
    collectorNumber: 'RLC-0442',
    upcBarcode: '000000000107',
    baseCode: 'RLC 2022 USA',
    wheelType: 'Real Riders',
    suggestedPurchasePrice: 35.0,
  ),
];

/// The subset of [kDemoCatalog] inserted into a fresh collection on first
/// launch, clearly labeled as sample data (see AppStrings.demoSeedDisclaimer).
List<DemoCatalogEntry> get seededDemoEntries => kDemoCatalog.take(5).toList();

/// Seeds the collection with sample data on a fresh install.
///
/// Deciding whether to seed is based on a real existence check (is the
/// vehicles table empty?) rather than a separate "hasSeeded" flag — a flag
/// can end up out of sync with the data if the process dies mid-seed. The
/// whole insert also runs in a single transaction, so an interrupted first
/// launch rolls back cleanly instead of leaving a partial set of rows.
Future<void> seedDatabaseIfEmpty(AppDatabase db) async {
  final existingCount = await db.vehicleDao.countVehicles();
  if (existingCount > 0) return;

  await db.transaction(() async {
    final now = DateTime.now();
    for (var i = 0; i < seededDemoEntries.length; i++) {
      final entry = seededDemoEntries[i];
      final vehicleId = generateId();
      await db.into(db.vehicles).insert(
            VehiclesCompanion.insert(
              id: vehicleId,
              name: entry.name,
              releaseYear: entry.releaseYear,
              series: entry.series,
              color: entry.color,
              itemFormat: entry.itemFormat.name,
              condition: entry.condition.name,
              category: Value(entry.category.name),
              scale: Value(entry.scale),
              toyNumber: Value(entry.toyNumber),
              collectorNumber: Value(entry.collectorNumber),
              upcBarcode: Value(entry.upcBarcode),
              baseCode: Value(entry.baseCode),
              wheelType: Value(entry.wheelType),
              purchasePrice: Value(entry.suggestedPurchasePrice),
              purchaseDate: Value(now.subtract(Duration(days: 30 * (i + 1)))),
              notes: const Value(
                'Sample data included with the app for demonstration purposes.',
              ),
              createdAt: now.subtract(Duration(hours: i)),
              updatedAt: now.subtract(Duration(hours: i)),
            ),
          );
    }
  });
}
