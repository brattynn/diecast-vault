class VehiclePhoto {
  final String id;
  final String vehicleId;
  final String filePath;
  final int sortOrder;

  const VehiclePhoto({
    required this.id,
    required this.vehicleId,
    required this.filePath,
    required this.sortOrder,
  });

  VehiclePhoto copyWith({int? sortOrder}) => VehiclePhoto(
        id: id,
        vehicleId: vehicleId,
        filePath: filePath,
        sortOrder: sortOrder ?? this.sortOrder,
      );
}
