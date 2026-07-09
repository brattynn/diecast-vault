import 'dart:convert';

import 'package:http/http.dart' as http;

import '../data/enums/item_format.dart';
import '../data/enums/pricing_confidence.dart';
import '../data/enums/pricing_source.dart';
import '../data/models/diecast_vehicle.dart';
import '../data/models/price_estimate.dart';
import '../repositories/settings_repository.dart';
import 'pricing_provider.dart';

/// Thrown when the backend pricing proxy isn't configured or can't be
/// reached. The UI should surface this as "pricing unavailable", not crash.
class EbayPricingUnavailableException implements Exception {
  final String message;
  EbayPricingUnavailableException(this.message);

  @override
  String toString() => message;
}

/// Placeholder for a future real eBay Active Listings integration.
///
/// This NEVER calls eBay directly and NEVER holds eBay credentials — it
/// only calls a user-configured backend proxy URL (see /backend for the
/// Cloudflare Worker design). If no backend URL is configured, or the
/// request fails, it throws [EbayPricingUnavailableException] rather than
/// silently falling back to another provider; PricingRepository decides
/// what to do about that.
///
/// TODO(ebay): once a real backend is deployed, this provider needs no
/// changes — it already speaks the normalized /price-search contract.
class EbayActiveListingsPricingProvider implements PricingProvider {
  final SettingsRepository _settingsRepository;
  final http.Client _client;

  EbayActiveListingsPricingProvider(
    this._settingsRepository, {
    http.Client? client,
  }) : _client = client ?? http.Client();

  @override
  PricingSource get source => PricingSource.ebayActiveListingsPlaceholder;

  @override
  Future<PriceEstimate> getEstimate(DiecastVehicle vehicle) async {
    final backendUrl = _settingsRepository.backendUrl;
    if (backendUrl == null || backendUrl.isEmpty) {
      throw EbayPricingUnavailableException(
        'No backend pricing endpoint is configured. Set one in Settings, '
        'or switch on Mock Pricing Mode to use demo estimates.',
      );
    }

    final uri = Uri.parse(backendUrl).replace(
      path: '/price-search',
      queryParameters: {
        'query': '${vehicle.name} ${vehicle.series}'.trim(),
        'year': '${vehicle.releaseYear}',
        'series': vehicle.series,
        'condition': vehicle.condition.name,
        'cardedLoose': vehicle.itemFormat == ItemFormat.carded
            ? 'carded'
            : 'loose',
        if (vehicle.upcBarcode != null) 'barcode': vehicle.upcBarcode!,
      },
    );

    http.Response response;
    try {
      response = await _client.get(uri).timeout(const Duration(seconds: 10));
    } catch (e) {
      throw EbayPricingUnavailableException(
        'Could not reach the pricing backend: $e',
      );
    }

    if (response.statusCode != 200) {
      throw EbayPricingUnavailableException(
        'Pricing backend returned HTTP ${response.statusCode}.',
      );
    }

    final Map<String, dynamic> json;
    try {
      json = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      throw EbayPricingUnavailableException(
        'Pricing backend returned an unexpected response.',
      );
    }

    return PriceEstimate(
      itemId: vehicle.id,
      lowEstimate: (json['low'] as num? ?? 0).toDouble(),
      averageEstimate: (json['average'] as num? ?? 0).toDouble(),
      medianEstimate: (json['median'] as num? ?? 0).toDouble(),
      highEstimate: (json['high'] as num? ?? 0).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      source: PricingSource.ebayActiveListingsPlaceholder,
      confidence: _parseConfidence(json['confidence'] as String?),
      sampleSize: (json['listingCount'] as num? ?? 0).toInt(),
      activeListingCount: (json['listingCount'] as num? ?? 0).toInt(),
      lastUpdated: DateTime.now(),
      notes: 'Based on active marketplace listings, not confirmed sales.',
    );
  }

  PricingConfidence _parseConfidence(String? value) {
    return switch (value) {
      'high' => PricingConfidence.high,
      'medium' => PricingConfidence.medium,
      _ => PricingConfidence.low,
    };
  }
}
