import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/enums/condition.dart';
import '../../data/enums/item_format.dart';
import '../../data/enums/vehicle_category.dart';

class ConditionChip extends StatelessWidget {
  final Condition condition;

  const ConditionChip({super.key, required this.condition});

  @override
  Widget build(BuildContext context) => _Chip(label: condition.label);
}

class FormatChip extends StatelessWidget {
  final ItemFormat format;

  const FormatChip({super.key, required this.format});

  @override
  Widget build(BuildContext context) => _Chip(
        label: format.label,
        color: format == ItemFormat.carded
            ? AppColors.infoBlue
            : AppColors.chromeSilver,
      );
}

class CategoryChip extends StatelessWidget {
  final VehicleCategory category;

  const CategoryChip({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final isSpecial = category == VehicleCategory.treasureHunt ||
        category == VehicleCategory.superTreasureHunt;
    return _Chip(
      label: category.label,
      color: isSpecial
          ? AppColors.treasureHuntPurple
          : category == VehicleCategory.rlc
              ? AppColors.accent
              : AppColors.textSecondary,
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Color color;

  const _Chip({required this.label, this.color = AppColors.textSecondary});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
