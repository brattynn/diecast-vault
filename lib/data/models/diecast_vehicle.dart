import '../enums/condition.dart';
import '../enums/item_format.dart';
import '../enums/vehicle_category.dart';
import 'vehicle_photo.dart';

class DiecastVehicle {
  final String id;

  // Core fields
  final String name;
  final int releaseYear;
  final String series;
  final String color;
  final ItemFormat itemFormat;
  final Condition condition;
  final int quantityOwned;

  // Optional fields
  final String? manufacturerRepresented;
  final String? scale;
  final String? toyNumber;
  final String? collectorNumber;
  final String? upcBarcode;
  final String? baseCode;
  final String? wheelType;
  final VehicleCategory category;
  final double? purchasePrice;
  final DateTime? purchaseDate;
  final String? storageLocation;
  final String? notes;
  final bool isFavorite;

  /// When set, pricing always uses this value (see ManualPricingProvider)
  /// instead of the mock/eBay providers.
  final double? manualValuation;

  final DateTime createdAt;
  final DateTime updatedAt;

  final List<VehiclePhoto> photos;

  const DiecastVehicle({
    required this.id,
    required this.name,
    required this.releaseYear,
    required this.series,
    required this.color,
    required this.itemFormat,
    required this.condition,
    required this.quantityOwned,
    this.manufacturerRepresented,
    this.scale,
    this.toyNumber,
    this.collectorNumber,
    this.upcBarcode,
    this.baseCode,
    this.wheelType,
    this.category = VehicleCategory.mainline,
    this.purchasePrice,
    this.purchaseDate,
    this.storageLocation,
    this.notes,
    this.isFavorite = false,
    this.manualValuation,
    required this.createdAt,
    required this.updatedAt,
    this.photos = const [],
  });

  String? get primaryPhotoPath =>
      photos.isEmpty ? null : photos.first.filePath;

  DiecastVehicle copyWith({
    String? name,
    int? releaseYear,
    String? series,
    String? color,
    ItemFormat? itemFormat,
    Condition? condition,
    int? quantityOwned,
    String? manufacturerRepresented,
    String? scale,
    String? toyNumber,
    String? collectorNumber,
    String? upcBarcode,
    String? baseCode,
    String? wheelType,
    VehicleCategory? category,
    double? purchasePrice,
    DateTime? purchaseDate,
    String? storageLocation,
    String? notes,
    bool? isFavorite,
    double? manualValuation,
    bool clearManualValuation = false,
    DateTime? updatedAt,
    List<VehiclePhoto>? photos,
  }) {
    return DiecastVehicle(
      id: id,
      name: name ?? this.name,
      releaseYear: releaseYear ?? this.releaseYear,
      series: series ?? this.series,
      color: color ?? this.color,
      itemFormat: itemFormat ?? this.itemFormat,
      condition: condition ?? this.condition,
      quantityOwned: quantityOwned ?? this.quantityOwned,
      manufacturerRepresented:
          manufacturerRepresented ?? this.manufacturerRepresented,
      scale: scale ?? this.scale,
      toyNumber: toyNumber ?? this.toyNumber,
      collectorNumber: collectorNumber ?? this.collectorNumber,
      upcBarcode: upcBarcode ?? this.upcBarcode,
      baseCode: baseCode ?? this.baseCode,
      wheelType: wheelType ?? this.wheelType,
      category: category ?? this.category,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      storageLocation: storageLocation ?? this.storageLocation,
      notes: notes ?? this.notes,
      isFavorite: isFavorite ?? this.isFavorite,
      manualValuation: clearManualValuation
          ? null
          : (manualValuation ?? this.manualValuation),
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      photos: photos ?? this.photos,
    );
  }
}
