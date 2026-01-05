/// Education Section - Academic background
library;

import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../data/portfolio_data.dart';
import '../../../widgets/common/section_header.dart';
import '../../../widgets/glassmorphism/glass_card.dart';
import '../../../widgets/animated/fade_in_widget.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < AppSpacing.tabletBreakpoint;
    final education = PortfolioData.education;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSpacing.lg : AppSpacing.xxl,
        vertical: AppSpacing.sectionVertical,
      ),
      child: Column(
        children: [
          const FadeInWidget(
            child: SectionHeader(
              title: 'Education',
              subtitle: 'My academic background',
            ),
          ),
          FadeInWidget(
            delay: const Duration(milliseconds: 200),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: GradientBorderCard(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Row(
                  children: [
                    // Icon
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusMd,
                        ),
                      ),
                      child: const Icon(
                        Icons.school_outlined,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    // Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            education.degree,
                            style: AppTypography.titleLarge,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            education.institution,
                            style: AppTypography.bodyMedium.copyWith(
                              color: AppColors.primaryEnd,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 14,
                                color: AppColors.textMuted,
                              ),
                              const SizedBox(width: AppSpacing.xxs),
                              Text(
                                education.location,
                                style: AppTypography.caption,
                              ),
                              const SizedBox(width: AppSpacing.md),
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 14,
                                color: AppColors.textMuted,
                              ),
                              const SizedBox(width: AppSpacing.xxs),
                              Text(
                                education.year,
                                style: AppTypography.caption,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Accomplishments
          const SizedBox(height: AppSpacing.xxl),
          FadeInWidget(
            delay: const Duration(milliseconds: 400),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          gradient: AppColors.accentGradient,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusSm,
                          ),
                        ),
                        child: const Icon(
                          Icons.emoji_events_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text('Accomplishments', style: AppTypography.titleMedium),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ...PortfolioData.accomplishments.asMap().entries.map((entry) {
                    return FadeInWidget(
                      delay: Duration(milliseconds: 500 + (entry.key * 150)),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: HoverGlassCard(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 4),
                                child: ShaderMask(
                                  shaderCallback: (bounds) => AppColors
                                      .accentGradient
                                      .createShader(bounds),
                                  child: const Icon(
                                    Icons.star,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Text(
                                  entry.value,
                                  style: AppTypography.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
