import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/collection_stats.dart';
import '../../../providers/dashboard_providers.dart';
import '../../../providers/settings_providers.dart';
import '../../widgets/disclaimer_banner.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/max_width_content.dart';
import '../../widgets/stat_tile.dart';
import '../../widgets/vehicle_thumbnail.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(collectionStatsProvider);
    final currency = ref.watch(settingsControllerProvider).currency;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appName)),
      body: statsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) =>
            Center(child: Text('Error loading dashboard: $error')),
        data: (stats) {
          if (stats.totalVehicles == 0) {
            return EmptyState(
              icon: Icons.garage_outlined,
              title: 'Your vault is empty',
              message:
                  'Add your first die-cast vehicle to start tracking your collection.',
              actionLabel: 'Add Vehicle',
              onAction: () => context.push('/vehicle/add'),
            );
          }
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(collectionStatsProvider),
            child: MaxWidthContent(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _StatsGrid(stats: stats, currency: currency),
                  const SizedBox(height: 16),
                  const DisclaimerBanner(
                    message: AppStrings.pricingDisclaimerLong,
                  ),
                  const SizedBox(height: 8),
                  const DisclaimerBanner(
                    message: AppStrings.demoSeedDisclaimer,
                    icon: Icons.science_outlined,
                  ),
                  const SizedBox(height: 24),
                  _SectionHeader(title: 'Recently Added'),
                  const SizedBox(height: 8),
                  _VehicleSummaryList(
                    summaries: stats.recentlyAdded,
                    currency: currency,
                  ),
                  const SizedBox(height: 24),
                  _SectionHeader(title: 'Highest Estimated Value'),
                  const SizedBox(height: 8),
                  _VehicleSummaryList(
                    summaries: stats.highestValue,
                    currency: currency,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  final CollectionStats stats;
  final String currency;

  const _StatsGrid({required this.stats, required this.currency});

  @override
  Widget build(BuildContext context) {
    final gainLoss = stats.estimatedGainLoss;
    final isGain = gainLoss >= 0;

    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      // A fixed tile height (rather than an aspect ratio) means the tiles
      // stay a sensible size on both narrow phone screens and wide desktop
      // windows — an aspect ratio tuned for one stretches or overflows on
      // the other.
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 100,
      ),
      children: [
        StatTile(
          label: 'Total Vehicles',
          value: '${stats.totalVehicles}',
          icon: Icons.directions_car_filled,
        ),
        StatTile(
          label: 'Estimated Value',
          value: CurrencyFormatter.format(
            stats.totalEstimatedValue,
            currencyCode: currency,
          ),
          icon: Icons.payments_outlined,
          valueColor: AppColors.accent,
        ),
        StatTile(
          label: 'Carded',
          value: '${stats.cardedCount}',
          icon: Icons.credit_card,
        ),
        StatTile(
          label: 'Loose',
          value: '${stats.looseCount}',
          icon: Icons.widgets_outlined,
        ),
        StatTile(
          label: 'Total Purchase Cost',
          value: CurrencyFormatter.format(
            stats.totalPurchaseCost,
            currencyCode: currency,
          ),
          icon: Icons.receipt_long_outlined,
        ),
        StatTile(
          label: isGain ? 'Estimated Gain' : 'Estimated Loss',
          value: CurrencyFormatter.format(
            gainLoss.abs(),
            currencyCode: currency,
          ),
          icon: isGain ? Icons.trending_up : Icons.trending_down,
          valueColor: isGain ? AppColors.gainGreen : AppColors.lossRed,
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _VehicleSummaryList extends StatelessWidget {
  final List<VehicleValueSummary> summaries;
  final String currency;

  const _VehicleSummaryList({required this.summaries, required this.currency});

  @override
  Widget build(BuildContext context) {
    if (summaries.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Text(
          'Nothing to show yet.',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
      );
    }
    return Column(
      children: summaries.map((summary) {
        final vehicle = summary.vehicle;
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            onTap: () => context.push('/vehicle/${vehicle.id}'),
            leading: VehicleThumbnail(
              photoPath: vehicle.primaryPhotoPath,
              size: 44,
            ),
            title: Text(
              vehicle.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            subtitle: Text(
              '${vehicle.series} · ${vehicle.releaseYear}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
            trailing: Text(
              summary.estimatedTotalValue != null
                  ? CurrencyFormatter.format(
                      summary.estimatedTotalValue!,
                      currencyCode: currency,
                    )
                  : '—',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.accent,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
