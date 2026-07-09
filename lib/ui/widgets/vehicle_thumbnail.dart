import 'dart:io';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class VehicleThumbnail extends StatelessWidget {
  final String? photoPath;
  final double size;

  const VehicleThumbnail({super.key, required this.photoPath, this.size = 56});

  @override
  Widget build(BuildContext context) {
    final path = photoPath;
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: size,
        height: size,
        child: path == null
            ? Container(
                color: AppColors.surfaceRaised,
                child: Icon(
                  Icons.directions_car_filled,
                  color: AppColors.textDisabled,
                  size: size * 0.5,
                ),
              )
            : Image.file(
                File(path),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppColors.surfaceRaised,
                  child: Icon(
                    Icons.broken_image_outlined,
                    color: AppColors.textDisabled,
                    size: size * 0.5,
                  ),
                ),
              ),
      ),
    );
  }
}
