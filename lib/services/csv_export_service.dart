import 'dart:io';

import 'package:csv/csv.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../data/enums/item_format.dart';
import '../data/models/diecast_vehicle.dart';
import '../data/models/pricing_history_entry.dart';

/// Writes the collection to a CSV file in the app's documents directory
/// and offers to share it. CSV import back into the app is a documented
/// future feature, not implemented in the MVP (see Settings screen).
class CsvExportService {
  static const _headers = [
    'Name',
    'Series',
    'Release Year',
    'Color',
    'Format',
    'Condition',
    'Category',
    'Quantity',
    'Toy Number',
    'Collector Number',
    'UPC/Barcode',
    'Purchase Price',
    'Purchase Date',
    'Storage Location',
    'Favorite',
    'Estimated Unit Value',
    'Estimated Total Value',
    'Notes',
  ];

  Future<File> exportVehicles(
    List<DiecastVehicle> vehicles,
    Map<String, PricingHistoryEntry> latestEstimates,
  ) async {
    final rows = <List<dynamic>>[_headers];

    for (final vehicle in vehicles) {
      final estimate = latestEstimates[vehicle.id];
      final unitValue = estimate?.medianEstimate;
      rows.add([
        vehicle.name,
        vehicle.series,
        vehicle.releaseYear,
        vehicle.color,
        vehicle.itemFormat == ItemFormat.carded ? 'Carded' : 'Loose',
        vehicle.condition.name,
        vehicle.category.name,
        vehicle.quantityOwned,
        vehicle.toyNumber ?? '',
        vehicle.collectorNumber ?? '',
        vehicle.upcBarcode ?? '',
        vehicle.purchasePrice ?? '',
        vehicle.purchaseDate?.toIso8601String() ?? '',
        vehicle.storageLocation ?? '',
        vehicle.isFavorite ? 'Yes' : 'No',
        unitValue ?? '',
        unitValue != null ? unitValue * vehicle.quantityOwned : '',
        vehicle.notes ?? '',
      ]);
    }

    final csvString = const ListToCsvConverter().convert(rows);

    final docsDir = await getApplicationDocumentsDirectory();
    final exportsDir = Directory(p.join(docsDir.path, 'exports'));
    if (!await exportsDir.exists()) {
      await exportsDir.create(recursive: true);
    }

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final file = File(
      p.join(exportsDir.path, 'diecast_vault_export_$timestamp.csv'),
    );
    await file.writeAsString(csvString);
    return file;
  }

  Future<void> shareExportedFile(File file) async {
    await Share.shareXFiles(
      [XFile(file.path)],
      text: 'Diecast Vault collection export',
    );
  }
}
