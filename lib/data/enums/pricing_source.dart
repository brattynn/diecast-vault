/// Where a [PriceEstimate] came from. See lib/pricing/ for the provider
/// implementations behind each source.
enum PricingSource { mock, manual, ebayActiveListingsPlaceholder }

extension PricingSourceLabel on PricingSource {
  String get label => switch (this) {
        PricingSource.mock => 'Demo Pricing Model',
        PricingSource.manual => 'Manual Valuation',
        PricingSource.ebayActiveListingsPlaceholder =>
          'eBay Active Listings (placeholder)',
      };
}
