// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pricing_dao.dart';

// ignore_for_file: type=lint
mixin _$PricingDaoMixin on DatabaseAccessor<AppDatabase> {
  $VehiclesTable get vehicles => attachedDatabase.vehicles;
  $PricingHistoryEntriesTable get pricingHistoryEntries =>
      attachedDatabase.pricingHistoryEntries;
  PricingDaoManager get managers => PricingDaoManager(this);
}

class PricingDaoManager {
  final _$PricingDaoMixin _db;
  PricingDaoManager(this._db);
  $$VehiclesTableTableManager get vehicles =>
      $$VehiclesTableTableManager(_db.attachedDatabase, _db.vehicles);
  $$PricingHistoryEntriesTableTableManager get pricingHistoryEntries =>
      $$PricingHistoryEntriesTableTableManager(
        _db.attachedDatabase,
        _db.pricingHistoryEntries,
      );
}
