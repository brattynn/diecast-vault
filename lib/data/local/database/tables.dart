import 'package:drift/drift.dart';

/// One row per catalog entry. Enum fields (item format, condition, category)
/// are stored as their Dart enum `.name` string and parsed back in
/// VehicleRepository, keeping the DB layer free of enum-specific codegen.
///
/// Generated row classes are renamed via @DataClassName so they don't
/// collide with the plain domain models of the same conceptual name in
/// lib/data/models/ (e.g. VehiclePhotos table vs. the VehiclePhoto model).
@DataClassName('VehicleRow')
class Vehicles extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get releaseYear => integer()();
  TextColumn get series => text()();
  TextColumn get color => text()();
  TextColumn get itemFormat => text()();
  TextColumn get condition => text()();
  IntColumn get quantityOwned => integer().withDefault(const Constant(1))();

  TextColumn get manufacturerRepresented => text().nullable()();
  TextColumn get scale => text().nullable()();
  TextColumn get toyNumber => text().nullable()();
  TextColumn get collectorNumber => text().nullable()();
  TextColumn get upcBarcode => text().nullable()();
  TextColumn get baseCode => text().nullable()();
  TextColumn get wheelType => text().nullable()();
  TextColumn get category => text().withDefault(const Constant('mainline'))();
  RealColumn get purchasePrice => real().nullable()();
  DateTimeColumn get purchaseDate => dateTime().nullable()();
  TextColumn get storageLocation => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  RealColumn get manualValuation => real().nullable()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('VehiclePhotoRow')
class VehiclePhotos extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  TextColumn get filePath => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PricingHistoryRow')
class PricingHistoryEntries extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId =>
      text().references(Vehicles, #id, onDelete: KeyAction.cascade)();
  RealColumn get lowEstimate => real()();
  RealColumn get averageEstimate => real()();
  RealColumn get medianEstimate => real()();
  RealColumn get highEstimate => real()();
  TextColumn get currency => text()();
  TextColumn get source => text()();
  TextColumn get confidence => text()();
  IntColumn get sampleSize => integer()();
  IntColumn get activeListingCount => integer()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get recordedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
