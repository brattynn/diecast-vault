import '../enums/pricing_confidence.dart';
import '../enums/pricing_source.dart';

/// A single point-in-time pricing estimate for a vehicle. Returned by any
/// [PricingProvider] and, once persisted, backed by a PricingHistoryEntries
/// row (see [PricingHistoryEntry]).
class PriceEstimate {
  final String itemId;
  final double lowEstimate;
  final double averageEstimate;
  final double medianEstimate;
  final double highEstimate;
  final String currency;
  final PricingSource source;
  final PricingConfidence confidence;
  final int sampleSize;
  final int activeListingCount;
  final DateTime lastUpdated;
  final String? notes;

  const PriceEstimate({
    required this.itemId,
    required this.lowEstimate,
    required this.averageEstimate,
    required this.medianEstimate,
    required this.highEstimate,
    required this.currency,
    required this.source,
    required this.confidence,
    required this.sampleSize,
    required this.activeListingCount,
    required this.lastUpdated,
    this.notes,
  });
}
