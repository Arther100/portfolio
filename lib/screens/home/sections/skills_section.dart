/// Skills Section - Categorized skill display
library;

import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../data/portfolio_data.dart';
import '../../../widgets/common/section_header.dart';
import '../../../widgets/common/skill_chip.dart';
import '../../../widgets/glassmorphism/glass_card.dart';
import '../../../widgets/animated/fade_in_widget.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'mobile development':
        return Icons.phone_android;
      case 'backend & apis':
        return Icons.api;
      case 'database':
        return Icons.storage;
      case 'development tools':
        return Icons.build_circle;
      case 'soft skills':
        return Icons.psychology;
      default:
        return Icons.code;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < AppSpacing.tabletBreakpoint;
    final isDesktop = screenWidth >= AppSpacing.desktopBreakpoint;

    int crossAxisCount = 1;
    if (isDesktop) {
      crossAxisCount = 3;
    } else if (!isMobile) {
      crossAxisCount = 2;
    }

    final categories = PortfolioData.skillCategories.entries.toList();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSpacing.lg : AppSpacing.xxl,
        vertical: AppSpacing.sectionVertical,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.backgroundSecondary, AppColors.background],
        ),
      ),
      child: Column(
        children: [
          const FadeInWidget(
            child: SectionHeader(
              title: 'Skills & Expertise',
              subtitle: 'Technologies and abilities I\'ve mastered',
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: AppSpacing.lg,
                mainAxisSpacing: AppSpacing.lg,
                childAspectRatio: isMobile ? 1.4 : 1.3,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return FadeInWidget(
                  delay: Duration(milliseconds: 100 * index),
                  child: _SkillCategoryCard(
                    title: category.key,
                    skills: category.value,
                    icon: _getCategoryIcon(category.key),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillCategoryCard extends StatelessWidget {
  final String title;
  final List<String> skills;
  final IconData icon;

  const _SkillCategoryCard({
    required this.title,
    required this.skills,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return HoverGlassCard(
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
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: AppTypography.titleMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: skills.map((skill) => SkillChip(label: skill)).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
