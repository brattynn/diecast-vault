import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/enums/pricing_source.dart';
import '../../../providers/pricing_providers.dart';
import '../../widgets/estimate_badge.dart';

/// A simple chronological list of past pricing estimates for a vehicle,
/// embedded on the Vehicle Detail screen (see spec's "PricingHistoryScreen
/// or pricing section on detail screen" — a full list satisfies the MVP
/// without needing charting).
class PricingHistorySection extends ConsumerWidget {
  final String vehicleId;
  final String currency;

  const PricingHistorySection({
    super.key,
    required this.vehicleId,
    required this.currency,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(pricingHistoryProvider(vehicleId));

    return historyAsync.when(
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Text('Could not load pricing history: $error'),
      data: (history) {
        if (history.length <= 1) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'No earlier estimates yet — refresh again later to build up a history.',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          );
        }
        // Skip the first entry — it's shown as the "current" estimate above.
        final previous = history.skip(1).toList();
        return Column(
          children: previous.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceRaised,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.surfaceBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            CurrencyFormatter.format(
                              entry.medianEstimate,
                              currencyCode: entry.currency,
                            ),
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${entry.source.label} · ${DateFormatter.dateTime(entry.recordedAt)}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    EstimateBadge(confidence: entry.confidence),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
