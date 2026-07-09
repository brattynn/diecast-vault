import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/enums/condition.dart';
import '../data/enums/item_format.dart';
import '../data/models/collection_stats.dart';
import 'pricing_providers.dart';
import 'vehicle_providers.dart';

enum SortOption {
  nameAsc,
  nameDesc,
  yearNewest,
  yearOldest,
  dateAddedNewest,
  dateAddedOldest,
  valueHighest,
  valueLowest,
  purchasePriceHighest,
  purchasePriceLowest,
  quantityHighest,
  quantityLowest,
}

extension SortOptionLabel on SortOption {
  String get label => switch (this) {
        SortOption.nameAsc => 'Name (A–Z)',
        SortOption.nameDesc => 'Name (Z–A)',
        SortOption.yearNewest => 'Release Year (Newest)',
        SortOption.yearOldest => 'Release Year (Oldest)',
        SortOption.dateAddedNewest => 'Date Added (Newest)',
        SortOption.dateAddedOldest => 'Date Added (Oldest)',
        SortOption.valueHighest => 'Estimated Value (Highest)',
        SortOption.valueLowest => 'Estimated Value (Lowest)',
        SortOption.purchasePriceHighest => 'Purchase Price (Highest)',
        SortOption.purchasePriceLowest => 'Purchase Price (Lowest)',
        SortOption.quantityHighest => 'Quantity (Highest)',
        SortOption.quantityLowest => 'Quantity (Lowest)',
      };
}

class CollectionFilterState {
  final String searchQuery;
  final ItemFormat? formatFilter;
  final Condition? conditionFilter;
  final bool favoritesOnly;
  final SortOption sort;

  const CollectionFilterState({
    this.searchQuery = '',
    this.formatFilter,
    this.conditionFilter,
    this.favoritesOnly = false,
    this.sort = SortOption.dateAddedNewest,
  });

  bool get hasActiveFilters =>
      formatFilter != null || conditionFilter != null || favoritesOnly;
}

class CollectionFilterController extends StateNotifier<CollectionFilterState> {
  CollectionFilterController() : super(const CollectionFilterState());

  void setSearchQuery(String query) {
    state = CollectionFilterState(
      searchQuery: query,
      formatFilter: state.formatFilter,
      conditionFilter: state.conditionFilter,
      favoritesOnly: state.favoritesOnly,
      sort: state.sort,
    );
  }

  void setFormatFilter(ItemFormat? format) {
    state = CollectionFilterState(
      searchQuery: state.searchQuery,
      formatFilter: format,
      conditionFilter: state.conditionFilter,
      favoritesOnly: state.favoritesOnly,
      sort: state.sort,
    );
  }

  void setConditionFilter(Condition? condition) {
    state = CollectionFilterState(
      searchQuery: state.searchQuery,
      formatFilter: state.formatFilter,
      conditionFilter: condition,
      favoritesOnly: state.favoritesOnly,
      sort: state.sort,
    );
  }

  void setFavoritesOnly(bool value) {
    state = CollectionFilterState(
      searchQuery: state.searchQuery,
      formatFilter: state.formatFilter,
      conditionFilter: state.conditionFilter,
      favoritesOnly: value,
      sort: state.sort,
    );
  }

  void setSort(SortOption sort) {
    state = CollectionFilterState(
      searchQuery: state.searchQuery,
      formatFilter: state.formatFilter,
      conditionFilter: state.conditionFilter,
      favoritesOnly: state.favoritesOnly,
      sort: sort,
    );
  }

  void clearFilters() {
    state = CollectionFilterState(
      searchQuery: state.searchQuery,
      sort: state.sort,
    );
  }
}

final collectionFilterProvider =
    StateNotifierProvider<CollectionFilterController, CollectionFilterState>(
        (ref) => CollectionFilterController());

/// The full vehicle list, joined with resolved pricing and filtered/sorted
/// per [collectionFilterProvider]. Used by the Collection screen; also the
/// base data set the dashboard's "recently added"/"highest value" reuse via
/// [collectionStatsProvider].
final filteredSortedVehiclesProvider =
    Provider<AsyncValue<List<VehicleValueSummary>>>((ref) {
  final vehiclesAsync = ref.watch(allVehiclesProvider);
  final estimatesAsync = ref.watch(latestEstimatesMapProvider);
  final filter = ref.watch(collectionFilterProvider);

  if (vehiclesAsync.isLoading || estimatesAsync.isLoading) {
    return const AsyncValue.loading();
  }
  if (vehiclesAsync.hasError) {
    return AsyncValue.error(
      vehiclesAsync.error!,
      vehiclesAsync.stackTrace ?? StackTrace.current,
    );
  }
  if (estimatesAsync.hasError) {
    return AsyncValue.error(
      estimatesAsync.error!,
      estimatesAsync.stackTrace ?? StackTrace.current,
    );
  }

  final vehicles = vehiclesAsync.value ?? const [];
  final estimates = estimatesAsync.value ?? const {};

  var summaries = vehicles.map((vehicle) {
    final estimate = estimates[vehicle.id];
    final unitValue = estimate?.medianEstimate;
    return VehicleValueSummary(
      vehicle: vehicle,
      estimatedUnitValue: unitValue,
      estimatedTotalValue:
          unitValue == null ? null : unitValue * vehicle.quantityOwned,
    );
  }).toList();

  final query = filter.searchQuery.trim().toLowerCase();
  if (query.isNotEmpty) {
    summaries = summaries.where((s) {
      final v = s.vehicle;
      return v.name.toLowerCase().contains(query) ||
          v.series.toLowerCase().contains(query) ||
          v.releaseYear.toString().contains(query) ||
          (v.notes?.toLowerCase().contains(query) ?? false) ||
          (v.upcBarcode?.toLowerCase().contains(query) ?? false) ||
          (v.toyNumber?.toLowerCase().contains(query) ?? false) ||
          (v.collectorNumber?.toLowerCase().contains(query) ?? false);
    }).toList();
  }
  if (filter.formatFilter != null) {
    summaries =
        summaries.where((s) => s.vehicle.itemFormat == filter.formatFilter).toList();
  }
  if (filter.conditionFilter != null) {
    summaries = summaries
        .where((s) => s.vehicle.condition == filter.conditionFilter)
        .toList();
  }
  if (filter.favoritesOnly) {
    summaries = summaries.where((s) => s.vehicle.isFavorite).toList();
  }

  summaries.sort((a, b) => switch (filter.sort) {
        SortOption.nameAsc =>
          a.vehicle.name.toLowerCase().compareTo(b.vehicle.name.toLowerCase()),
        SortOption.nameDesc =>
          b.vehicle.name.toLowerCase().compareTo(a.vehicle.name.toLowerCase()),
        SortOption.yearNewest =>
          b.vehicle.releaseYear.compareTo(a.vehicle.releaseYear),
        SortOption.yearOldest =>
          a.vehicle.releaseYear.compareTo(b.vehicle.releaseYear),
        SortOption.dateAddedNewest =>
          b.vehicle.createdAt.compareTo(a.vehicle.createdAt),
        SortOption.dateAddedOldest =>
          a.vehicle.createdAt.compareTo(b.vehicle.createdAt),
        SortOption.valueHighest => (b.estimatedTotalValue ?? 0)
            .compareTo(a.estimatedTotalValue ?? 0),
        SortOption.valueLowest => (a.estimatedTotalValue ?? 0)
            .compareTo(b.estimatedTotalValue ?? 0),
        SortOption.purchasePriceHighest => (b.vehicle.purchasePrice ?? 0)
            .compareTo(a.vehicle.purchasePrice ?? 0),
        SortOption.purchasePriceLowest => (a.vehicle.purchasePrice ?? 0)
            .compareTo(b.vehicle.purchasePrice ?? 0),
        SortOption.quantityHighest =>
          b.vehicle.quantityOwned.compareTo(a.vehicle.quantityOwned),
        SortOption.quantityLowest =>
          a.vehicle.quantityOwned.compareTo(b.vehicle.quantityOwned),
      });

  return AsyncValue.data(summaries);
});
