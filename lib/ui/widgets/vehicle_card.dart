import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/models/collection_stats.dart';
import 'condition_chip.dart';
import 'vehicle_thumbnail.dart';

class VehicleCard extends StatelessWidget {
  final VehicleValueSummary summary;
  final String currency;
  final VoidCallback onTap;

  const VehicleCard({
    super.key,
    required this.summary,
    required this.currency,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final vehicle = summary.vehicle;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              VehicleThumbnail(photoPath: vehicle.primaryPhotoPath, size: 64),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            vehicle.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (vehicle.isFavorite)
                          const Icon(Icons.star,
                              size: 16, color: AppColors.accent),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${vehicle.series} · ${vehicle.releaseYear}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        FormatChip(format: vehicle.itemFormat),
                        ConditionChip(condition: vehicle.condition),
                        if (vehicle.quantityOwned > 1)
                          _QuantityChip(quantity: vehicle.quantityOwned),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    summary.estimatedTotalValue != null
                        ? CurrencyFormatter.format(
                            summary.estimatedTotalValue!,
                            currencyCode: currency,
                          )
                        : '—',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'est. value',
                    style: TextStyle(fontSize: 10, color: AppColors.textDisabled),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuantityChip extends StatelessWidget {
  final int quantity;

  const _QuantityChip({required this.quantity});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceRaised,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.surfaceBorder),
      ),
      child: Text(
        'x$quantity',
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
