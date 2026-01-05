/// Experience Section - Work history timeline
library;

import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../data/portfolio_data.dart';
import '../../../widgets/common/section_header.dart';
import '../../../widgets/glassmorphism/glass_card.dart';
import '../../../widgets/animated/fade_in_widget.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < AppSpacing.tabletBreakpoint;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSpacing.lg : AppSpacing.xxl,
        vertical: AppSpacing.sectionVertical,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.background, AppColors.backgroundSecondary],
        ),
      ),
      child: Column(
        children: [
          const FadeInWidget(
            child: SectionHeader(
              title: 'Experience',
              subtitle: 'My professional journey in software development',
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              children: PortfolioData.experiences.asMap().entries.map((entry) {
                return FadeInWidget(
                  delay: Duration(milliseconds: 200 + (entry.key * 200)),
                  child: _ExperienceCard(
                    experience: entry.value,
                    isLast: entry.key == PortfolioData.experiences.length - 1,
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExperienceCard extends StatefulWidget {
  final Experience experience;
  final bool isLast;

  const _ExperienceCard({required this.experience, required this.isLast});

  @override
  State<_ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<_ExperienceCard> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline
        SizedBox(
          width: 60,
          child: Column(
            children: [
              // Dot
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  gradient: widget.experience.isCurrent
                      ? AppColors.primaryGradient
                      : null,
                  color: widget.experience.isCurrent
                      ? null
                      : AppColors.surfaceLight,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: widget.experience.isCurrent
                        ? AppColors.primaryStart
                        : AppColors.glassBorder,
                    width: 2,
                  ),
                  boxShadow: widget.experience.isCurrent
                      ? [
                          BoxShadow(
                            color: AppColors.primaryStart.withValues(
                              alpha: 0.4,
                            ),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
              ),
              // Line
              if (!widget.isLast)
                Container(
                  width: 2,
                  height: 150,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.primaryStart.withValues(alpha: 0.5),
                        AppColors.glassBorder,
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        // Card
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: widget.isLast ? 0 : AppSpacing.xl),
            child: HoverGlassCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                if (widget.experience.isCurrent)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.sm,
                                      vertical: AppSpacing.xxs,
                                    ),
                                    margin: const EdgeInsets.only(
                                      right: AppSpacing.sm,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: AppColors.primaryGradient,
                                      borderRadius: BorderRadius.circular(
                                        AppSpacing.radiusSm,
                                      ),
                                    ),
                                    child: Text(
                                      'CURRENT',
                                      style: AppTypography.labelSmall.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                Expanded(
                                  child: Text(
                                    widget.experience.title,
                                    style: AppTypography.titleLarge,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              widget.experience.company,
                              style: AppTypography.titleSmall.copyWith(
                                color: AppColors.primaryEnd,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() => _isExpanded = !_isExpanded);
                        },
                        icon: AnimatedRotation(
                          turns: _isExpanded ? 0 : -0.25,
                          duration: const Duration(milliseconds: 200),
                          child: const Icon(
                            Icons.keyboard_arrow_down,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  // Meta
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 14,
                        color: AppColors.textMuted,
                      ),
                      const SizedBox(width: AppSpacing.xxs),
                      Text(
                        widget.experience.duration,
                        style: AppTypography.caption,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: AppColors.textMuted,
                      ),
                      const SizedBox(width: AppSpacing.xxs),
                      Text(
                        widget.experience.location,
                        style: AppTypography.caption,
                      ),
                    ],
                  ),
                  // Responsibilities
                  AnimatedCrossFade(
                    firstChild: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: AppSpacing.md),
                        const Divider(color: AppColors.glassBorder),
                        const SizedBox(height: AppSpacing.md),
                        ...widget.experience.responsibilities.map((r) {
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(
                                    top: 6,
                                    right: 12,
                                  ),
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    gradient: AppColors.primaryGradient,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    r,
                                    style: AppTypography.bodySmall,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                    secondChild: const SizedBox.shrink(),
                    crossFadeState: _isExpanded
                        ? CrossFadeState.showFirst
                        : CrossFadeState.showSecond,
                    duration: const Duration(milliseconds: 300),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
