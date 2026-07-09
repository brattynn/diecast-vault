import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// Generates a new v4 UUID string. Used for Vehicle, VehiclePhoto, and
/// PricingHistoryEntry primary keys since the app has no backend to assign
/// sequential IDs.
String generateId() => _uuid.v4();
