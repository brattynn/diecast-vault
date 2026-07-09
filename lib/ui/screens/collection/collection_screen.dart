import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/enums/condition.dart';
import '../../../data/enums/item_format.dart';
import '../../../providers/collection_providers.dart';
import '../../../providers/settings_providers.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/max_width_content.dart';
import '../../widgets/vehicle_card.dart';

class CollectionScreen extends ConsumerStatefulWidget {
  const CollectionScreen({super.key});

  @override
  ConsumerState<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends ConsumerState<CollectionScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final summariesAsync = ref.watch(filteredSortedVehiclesProvider);
    final filter = ref.watch(collectionFilterProvider);
    final filterController = ref.read(collectionFilterProvider.notifier);
    final currency = ref.watch(settingsControllerProvider).currency;

    return Scaffold(
      appBar: AppBar(title: const Text('Collection')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/vehicle/add'),
        child: const Icon(Icons.add),
      ),
      body: MaxWidthContent(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: TextField(
                controller: _searchController,
                onChanged: filterController.setSearchQuery,
                decoration: InputDecoration(
                  hintText: 'Search name, series, year, notes, barcode...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: filter.searchQuery.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            filterController.setSearchQuery('');
                          },
                        ),
                ),
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _FilterChip(
                    label: 'Carded',
                    selected: filter.formatFilter == ItemFormat.carded,
                    onSelected: (selected) => filterController.setFormatFilter(
                      selected ? ItemFormat.carded : null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Loose',
                    selected: filter.formatFilter == ItemFormat.loose,
                    onSelected: (selected) => filterController.setFormatFilter(
                      selected ? ItemFormat.loose : null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Favorites',
                    selected: filter.favoritesOnly,
                    onSelected: filterController.setFavoritesOnly,
                  ),
                  const SizedBox(width: 8),
                  _ConditionFilterChip(
                    selected: filter.conditionFilter,
                    onSelected: filterController.setConditionFilter,
                  ),
                  const SizedBox(width: 8),
                  _SortButton(
                    current: filter.sort,
                    onSelected: filterController.setSort,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: summariesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(child: Text('Error: $error')),
                data: (summaries) {
                  if (summaries.isEmpty) {
                    return EmptyState(
                      icon: Icons.search_off,
                      title: 'No vehicles found',
                      message:
                          filter.searchQuery.isEmpty && !filter.hasActiveFilters
                          ? 'Add your first die-cast vehicle to start tracking your collection.'
                          : 'Try adjusting your search or filters.',
                      actionLabel:
                          filter.searchQuery.isEmpty && !filter.hasActiveFilters
                          ? 'Add Vehicle'
                          : null,
                      onAction:
                          filter.searchQuery.isEmpty && !filter.hasActiveFilters
                          ? () => context.push('/vehicle/add')
                          : null,
                    );
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                    itemCount: summaries.length,
                    itemBuilder: (context, index) {
                      final summary = summaries[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: VehicleCard(
                          summary: summary,
                          currency: currency,
                          onTap: () =>
                              context.push('/vehicle/${summary.vehicle.id}'),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: onSelected,
      showCheckmark: false,
      selectedColor: AppColors.accent.withValues(alpha: 0.25),
    );
  }
}

class _ConditionFilterChip extends StatelessWidget {
  final Condition? selected;
  final ValueChanged<Condition?> onSelected;

  const _ConditionFilterChip({
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<Condition?>(
      initialValue: selected,
      onSelected: onSelected,
      itemBuilder: (context) => [
        const PopupMenuItem(value: null, child: Text('Any Condition')),
        ...Condition.values.map(
          (c) => PopupMenuItem(value: c, child: Text(c.label)),
        ),
      ],
      child: Chip(
        label: Text(selected?.label ?? 'Condition'),
        avatar: const Icon(Icons.expand_more, size: 16),
      ),
    );
  }
}

class _SortButton extends StatelessWidget {
  final SortOption current;
  final ValueChanged<SortOption> onSelected;

  const _SortButton({required this.current, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<SortOption>(
      initialValue: current,
      onSelected: onSelected,
      itemBuilder: (context) => SortOption.values
          .map((s) => PopupMenuItem(value: s, child: Text(s.label)))
          .toList(),
      child: const Chip(
        label: Text('Sort'),
        avatar: Icon(Icons.sort, size: 16),
      ),
    );
  }
}
