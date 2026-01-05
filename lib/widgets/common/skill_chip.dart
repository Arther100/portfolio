/// Skill Chip - Animated skill tag with gradient hover
library;

import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../core/constants/app_spacing.dart';

class SkillChip extends StatefulWidget {
  final String label;
  final bool isPrimary;
  final IconData? icon;

  const SkillChip({
    super.key,
    required this.label,
    this.isPrimary = false,
    this.icon,
  });

  @override
  State<SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<SkillChip> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          gradient: widget.isPrimary || _isHovered
              ? AppColors.primaryGradient
              : null,
          color: widget.isPrimary || _isHovered ? null : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusRound),
          border: Border.all(
            color: widget.isPrimary || _isHovered
                ? Colors.transparent
                : AppColors.glassBorder,
            width: 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColors.primaryStart.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.icon != null) ...[
              Icon(
                widget.icon,
                size: 14,
                color: widget.isPrimary || _isHovered
                    ? Colors.white
                    : AppColors.textSecondary,
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(
              widget.label,
              style: AppTypography.labelMedium.copyWith(
                color: widget.isPrimary || _isHovered
                    ? Colors.white
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Skill category with animated chips
class SkillCategory extends StatelessWidget {
  final String category;
  final List<String> skills;

  const SkillCategory({
    super.key,
    required this.category,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category,
          style: AppTypography.titleSmall.copyWith(color: AppColors.textAccent),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: skills.map((skill) => SkillChip(label: skill)).toList(),
        ),
      ],
    );
  }
}
