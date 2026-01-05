/// About Section - Profile objective and stats
library;

import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../data/portfolio_data.dart';
import '../../../widgets/common/section_header.dart';
import '../../../widgets/glassmorphism/glass_card.dart';
import '../../../widgets/animated/fade_in_widget.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < AppSpacing.tabletBreakpoint;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSpacing.lg : AppSpacing.xxl,
        vertical: AppSpacing.sectionVertical,
      ),
      child: Column(
        children: [
          const FadeInWidget(
            child: SectionHeader(
              title: 'About Me',
              subtitle: 'Passionate developer building innovative solutions',
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: isMobile
                ? Column(
                    children: [
                      _buildObjectiveCard(),
                      const SizedBox(height: AppSpacing.lg),
                      _buildStatsRow(isMobile),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _buildObjectiveCard()),
                      const SizedBox(width: AppSpacing.xl),
                      Expanded(child: _buildStatsColumn()),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildObjectiveCard() {
    return FadeInWidget(
      delay: const Duration(milliseconds: 200),
      child: GradientBorderCard(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  child: const Icon(
                    Icons.person_outline,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text('Professional Summary', style: AppTypography.titleMedium),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              PortfolioData.objective,
              style: AppTypography.bodyLarge.copyWith(height: 1.8),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow(bool isMobile) {
    return FadeInWidget(
      delay: const Duration(milliseconds: 400),
      child: Wrap(
        spacing: AppSpacing.md,
        runSpacing: AppSpacing.md,
        alignment: WrapAlignment.center,
        children: PortfolioData.stats.map((stat) {
          return SizedBox(
            width: isMobile ? 100 : 130,
            child: _StatCard(value: stat['value']!, label: stat['label']!),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildStatsColumn() {
    return Column(
      children: PortfolioData.stats.asMap().entries.map((entry) {
        return FadeInWidget(
          delay: Duration(milliseconds: 300 + (entry.key * 150)),
          child: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: _StatCard(
              value: entry.value['value']!,
              label: entry.value['label']!,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _StatCard extends StatefulWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: _isHovered ? AppColors.surfaceLight : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(
            color: _isHovered ? AppColors.primaryStart : AppColors.glassBorder,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppColors.primaryStart.withValues(alpha: 0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 5),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            ShaderMask(
              shaderCallback: (bounds) =>
                  AppColors.primaryGradient.createShader(bounds),
              child: Text(
                widget.value,
                style: AppTypography.displaySmall.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              widget.label,
              style: AppTypography.caption,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
