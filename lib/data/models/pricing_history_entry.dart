import '../enums/pricing_confidence.dart';
import '../enums/pricing_source.dart';
import 'price_estimate.dart';

/// A persisted [PriceEstimate] snapshot. The most recent entry for a
/// vehicle (by [recordedAt]) is treated as its "current" estimate — there
/// is no separate "latest price" table.
class PricingHistoryEntry {
  final String id;
  final String vehicleId;
  final double lowEstimate;
  final double averageEstimate;
  final double medianEstimate;
  final double highEstimate;
  final String currency;
  final PricingSource source;
  final PricingConfidence confidence;
  final int sampleSize;
  final int activeListingCount;
  final String? notes;
  final DateTime recordedAt;

  const PricingHistoryEntry({
    required this.id,
    required this.vehicleId,
    required this.lowEstimate,
    required this.averageEstimate,
    required this.medianEstimate,
    required this.highEstimate,
    required this.currency,
    required this.source,
    required this.confidence,
    required this.sampleSize,
    required this.activeListingCount,
    this.notes,
    required this.recordedAt,
  });

  PriceEstimate toPriceEstimate() => PriceEstimate(
        itemId: vehicleId,
        lowEstimate: lowEstimate,
        averageEstimate: averageEstimate,
        medianEstimate: medianEstimate,
        highEstimate: highEstimate,
        currency: currency,
        source: source,
        confidence: confidence,
        sampleSize: sampleSize,
        activeListingCount: activeListingCount,
        lastUpdated: recordedAt,
        notes: notes,
      );
}
