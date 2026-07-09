import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/enums/pricing_source.dart';
import '../../../data/models/diecast_vehicle.dart';
import '../../../data/models/pricing_history_entry.dart';
import '../../../providers/core_providers.dart';
import '../../../providers/pricing_providers.dart';
import '../../../providers/settings_providers.dart';
import '../../../providers/vehicle_providers.dart';
import '../../widgets/condition_chip.dart';
import '../../widgets/disclaimer_banner.dart';
import '../../widgets/estimate_badge.dart';
import '../pricing_history/pricing_history_section.dart';

class VehicleDetailScreen extends ConsumerStatefulWidget {
  final String vehicleId;

  const VehicleDetailScreen({super.key, required this.vehicleId});

  @override
  ConsumerState<VehicleDetailScreen> createState() => _VehicleDetailScreenState();
}

class _VehicleDetailScreenState extends ConsumerState<VehicleDetailScreen> {
  bool _isRefreshing = false;

  Future<void> _refreshPrice() async {
    final vehicle = ref.read(vehicleByIdProvider(widget.vehicleId)).value;
    if (vehicle == null) return;
    setState(() => _isRefreshing = true);
    try {
      await ref.read(pricingRepositoryProvider).refreshEstimate(vehicle);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Could not refresh pricing: $e')));
      }
    } finally {
      if (mounted) setState(() => _isRefreshing = false);
    }
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Vehicle'),
        content: const Text(
          'This permanently deletes this vehicle, its photos, and its pricing '
          'history. This can\'t be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.lossRed),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(vehicleRepositoryProvider).deleteVehicle(widget.vehicleId);
      if (mounted) context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final vehicleAsync = ref.watch(vehicleByIdProvider(widget.vehicleId));
    final currency = ref.watch(settingsControllerProvider).currency;

    return vehicleAsync.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stack) => Scaffold(body: Center(child: Text('Error: $error'))),
      data: (vehicle) {
        if (vehicle == null) {
          return const Scaffold(body: Center(child: Text('Vehicle not found.')));
        }

        final estimateAsync = ref.watch(latestEstimateProvider(widget.vehicleId));

        return Scaffold(
          appBar: AppBar(
            title: Text(vehicle.name, overflow: TextOverflow.ellipsis),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => context.push('/vehicle/${vehicle.id}/edit'),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: AppColors.lossRed),
                onPressed: _confirmDelete,
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              _PhotoGallery(vehicleId: vehicle.id),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      vehicle.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  if (vehicle.isFavorite)
                    const Icon(Icons.star, color: AppColors.accent),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${vehicle.series} · ${vehicle.releaseYear}',
                style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FormatChip(format: vehicle.itemFormat),
                  ConditionChip(condition: vehicle.condition),
                  CategoryChip(category: vehicle.category),
                ],
              ),
              const SizedBox(height: 24),

              estimateAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => _PricingErrorCard(message: '$error'),
                data: (estimate) => _PricingCard(
                  vehicleQuantity: vehicle.quantityOwned,
                  purchasePrice: vehicle.purchasePrice,
                  currency: currency,
                  estimate: estimate,
                  isRefreshing: _isRefreshing,
                  onRefresh: _refreshPrice,
                ),
              ),
              const SizedBox(height: 24),

              _MetadataSection(vehicle: vehicle, currency: currency),
              const SizedBox(height: 24),

              const Text(
                'Pricing History',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              PricingHistorySection(vehicleId: vehicle.id, currency: currency),
            ],
          ),
        );
      },
    );
  }
}

class _PhotoGallery extends ConsumerWidget {
  final String vehicleId;

  const _PhotoGallery({required this.vehicleId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photosAsync = ref.watch(photosForVehicleProvider(vehicleId));
    final photos = photosAsync.value ?? const [];

    if (photos.isEmpty) {
      return Container(
        height: 220,
        decoration: BoxDecoration(
          color: AppColors.surfaceRaised,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.surfaceBorder),
        ),
        child: const Center(
          child: Icon(Icons.directions_car_filled, size: 64, color: AppColors.textDisabled),
        ),
      );
    }

    return SizedBox(
      height: 240,
      child: PageView.builder(
        itemCount: photos.length,
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              File(photos[index].filePath),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => Container(
                color: AppColors.surfaceRaised,
                child: const Icon(Icons.broken_image_outlined, size: 48),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PricingCard extends StatelessWidget {
  final int vehicleQuantity;
  final double? purchasePrice;
  final String currency;
  final PricingHistoryEntry? estimate;
  final bool isRefreshing;
  final VoidCallback onRefresh;

  const _PricingCard({
    required this.vehicleQuantity,
    required this.purchasePrice,
    required this.currency,
    required this.estimate,
    required this.isRefreshing,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (estimate == null) {
      return _PricingErrorCard(
        message: 'No estimate yet.',
        onRefresh: onRefresh,
        isRefreshing: isRefreshing,
      );
    }

    final e = estimate!;
    final unitValue = e.medianEstimate;
    final totalValue = unitValue * vehicleQuantity;
    final totalPurchaseCost = (purchasePrice ?? 0) * vehicleQuantity;
    final gainLoss = totalValue - totalPurchaseCost;
    final isGain = gainLoss >= 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.surfaceBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Estimated Value',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              EstimateBadge(confidence: e.confidence),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            CurrencyFormatter.format(totalValue, currencyCode: currency),
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: AppColors.accent,
            ),
          ),
          if (vehicleQuantity > 1)
            Text(
              '${CurrencyFormatter.format(unitValue, currencyCode: currency)} each × $vehicleQuantity',
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          const SizedBox(height: 4),
          Text(
            'Range: ${CurrencyFormatter.format(e.lowEstimate, currencyCode: currency)} – '
            '${CurrencyFormatter.format(e.highEstimate, currencyCode: currency)}',
            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          if (purchasePrice != null)
            Row(
              children: [
                Icon(
                  isGain ? Icons.trending_up : Icons.trending_down,
                  size: 16,
                  color: isGain ? AppColors.gainGreen : AppColors.lossRed,
                ),
                const SizedBox(width: 6),
                Text(
                  '${isGain ? 'Gain' : 'Loss'}: '
                  '${CurrencyFormatter.format(gainLoss.abs(), currencyCode: currency)} vs. purchase cost',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isGain ? AppColors.gainGreen : AppColors.lossRed,
                  ),
                ),
              ],
            ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Source: ${e.source.label}\n'
                  'Updated: ${DateFormatter.relative(e.recordedAt)}',
                  style: const TextStyle(fontSize: 11, color: AppColors.textDisabled),
                ),
              ),
              OutlinedButton.icon(
                onPressed: isRefreshing ? null : onRefresh,
                icon: isRefreshing
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh, size: 16),
                label: const Text('Refresh'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const DisclaimerBanner(message: AppStrings.pricingDisclaimer),
        ],
      ),
    );
  }
}

class _PricingErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback? onRefresh;
  final bool isRefreshing;

  const _PricingErrorCard({
    required this.message,
    this.onRefresh,
    this.isRefreshing = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.surfaceBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pricing unavailable',
            style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 6),
          Text(message, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          if (onRefresh != null) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: isRefreshing ? null : onRefresh,
              icon: const Icon(Icons.refresh, size: 16),
              label: const Text('Try Again'),
            ),
          ],
        ],
      ),
    );
  }
}

class _MetadataSection extends StatelessWidget {
  final DiecastVehicle vehicle;
  final String currency;

  const _MetadataSection({required this.vehicle, required this.currency});

  @override
  Widget build(BuildContext context) {
    final rows = <(String, String)>[
      ('Color', vehicle.color),
      ('Quantity Owned', '${vehicle.quantityOwned}'),
      if (vehicle.manufacturerRepresented case final manufacturer?)
        ('Manufacturer / Model Represented', manufacturer),
      if (vehicle.scale case final scale?) ('Scale', scale),
      if (vehicle.toyNumber case final toyNumber?) ('Toy Number', toyNumber),
      if (vehicle.collectorNumber case final collectorNumber?)
        ('Collector Number', collectorNumber),
      if (vehicle.upcBarcode case final barcode?) ('UPC / Barcode', barcode),
      if (vehicle.baseCode case final baseCode?) ('Base Code', baseCode),
      if (vehicle.wheelType case final wheelType?) ('Wheel Type', wheelType),
      if (vehicle.purchasePrice case final purchasePrice?)
        ('Purchase Price', CurrencyFormatter.format(purchasePrice, currencyCode: currency)),
      if (vehicle.purchaseDate case final purchaseDate?)
        ('Purchase Date', DateFormatter.date(purchaseDate)),
      if (vehicle.storageLocation case final storageLocation?)
        ('Storage Location', storageLocation),
      if (vehicle.notes case final notes?) ('Notes', notes),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.surfaceBorder),
      ),
      child: Column(
        children: rows.map((row) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 160,
                  child: Text(
                    row.$1,
                    style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                  ),
                ),
                Expanded(
                  child: Text(
                    row.$2,
                    style: const TextStyle(fontSize: 13, color: AppColors.textPrimary),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
