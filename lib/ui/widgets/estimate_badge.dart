import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/enums/pricing_confidence.dart';

class EstimateBadge extends StatelessWidget {
  final PricingConfidence confidence;

  const EstimateBadge({super.key, required this.confidence});

  Color get _color => switch (confidence) {
        PricingConfidence.high => AppColors.gainGreen,
        PricingConfidence.medium => AppColors.accent,
        PricingConfidence.low => AppColors.textSecondary,
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 8, color: _color),
          const SizedBox(width: 6),
          Text(
            confidence.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _color,
            ),
          ),
        ],
      ),
    );
  }
}
