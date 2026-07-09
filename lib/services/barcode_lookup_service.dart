import '../data/local/seed/demo_seed_data.dart';
import '../data/models/diecast_vehicle.dart';
import '../repositories/vehicle_repository.dart';

/// Result of scanning a barcode. Barcode scanning can't uniquely identify
/// every Hot Wheels casting or variant, so a match is only ever a
/// starting point for the user to confirm/complete manually.
sealed class BarcodeLookupResult {
  const BarcodeLookupResult();
}

/// The barcode matches a vehicle already in the user's collection.
class BarcodeMatchedOwned extends BarcodeLookupResult {
  final DiecastVehicle vehicle;
  const BarcodeMatchedOwned(this.vehicle);
}

/// The barcode matches an entry in the small fictional demo catalog, but
/// the user doesn't own it yet — fields can be used to prefill Add/Edit.
class BarcodeMatchedCatalog extends BarcodeLookupResult {
  final DemoCatalogEntry entry;
  const BarcodeMatchedCatalog(this.entry);
}

/// No match anywhere. The scanned code is still usable — it's just not
/// recognized, so the user fills in the rest by hand.
class BarcodeNoMatch extends BarcodeLookupResult {
  const BarcodeNoMatch();
}

class BarcodeLookupService {
  final VehicleRepository _vehicleRepository;

  BarcodeLookupService(this._vehicleRepository);

  Future<BarcodeLookupResult> lookup(String barcode) async {
    final owned = await _vehicleRepository.getVehicleByBarcode(barcode);
    if (owned != null) return BarcodeMatchedOwned(owned);

    for (final entry in kDemoCatalog) {
      if (entry.upcBarcode == barcode) {
        return BarcodeMatchedCatalog(entry);
      }
    }

    return const BarcodeNoMatch();
  }
}
