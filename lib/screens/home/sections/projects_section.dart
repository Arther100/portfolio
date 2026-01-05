/// Projects Section - Showcase of all projects
library;

import 'package:flutter/material.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../data/portfolio_data.dart';
import '../../../widgets/common/section_header.dart';
import '../../../widgets/common/project_card.dart';
import '../../../widgets/animated/fade_in_widget.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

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

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSpacing.lg : AppSpacing.xxl,
        vertical: AppSpacing.sectionVertical,
      ),
      child: Column(
        children: [
          const FadeInWidget(
            child: SectionHeader(
              title: 'Projects',
              subtitle:
                  'A selection of projects I\'ve built and contributed to',
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Calculate card width based on number of columns
                final spacing = AppSpacing.lg;
                final cardWidth =
                    (constraints.maxWidth - (spacing * (crossAxisCount - 1))) /
                    crossAxisCount;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: List.generate(
                    PortfolioData.projects.length,
                    (index) => SizedBox(
                      width: cardWidth,
                      child: FadeInWidget(
                        delay: Duration(milliseconds: 100 * (index % 3)),
                        child: ProjectCard(
                          project: PortfolioData.projects[index],
                          index: index,
                        ),
                      ),
                    ),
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
