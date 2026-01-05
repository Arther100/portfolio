/// Section Header - Animated section title with decorative line
library;

import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../shimmer/shimmer_widget.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool showLine;
  final bool centerAlign;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showLine = true,
    this.centerAlign = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: centerAlign
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (showLine) ...[
          const ShimmerLine(width: 60, height: 3),
          const SizedBox(height: AppSpacing.md),
        ],
        ShaderMask(
          shaderCallback: (bounds) =>
              AppColors.primaryGradient.createShader(bounds),
          child: Text(
            title.toUpperCase(),
            style: AppTypography.headlineMedium.copyWith(
              color: Colors.white,
              letterSpacing: 2,
            ),
            textAlign: centerAlign ? TextAlign.center : TextAlign.left,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            subtitle!,
            style: AppTypography.bodyMedium,
            textAlign: centerAlign ? TextAlign.center : TextAlign.left,
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}

/// Mini section header for subsections
class MiniSectionHeader extends StatelessWidget {
  final String title;
  final IconData? icon;

  const MiniSectionHeader({super.key, required this.title, this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) ...[
          Container(
            padding: const EdgeInsets.all(AppSpacing.xs),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            ),
            child: Icon(icon, size: 16, color: Colors.white),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
        Text(
          title,
          style: AppTypography.titleMedium.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
