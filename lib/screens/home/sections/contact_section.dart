/// Contact Section - Contact info and call to action
library;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../data/portfolio_data.dart';
import '../../../widgets/common/section_header.dart';
import '../../../widgets/glassmorphism/glass_card.dart';
import '../../../widgets/animated/fade_in_widget.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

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
          colors: [AppColors.background, AppColors.backgroundTertiary],
        ),
      ),
      child: Column(
        children: [
          const FadeInWidget(
            child: SectionHeader(
              title: 'Get In Touch',
              subtitle: 'Let\'s discuss your next project',
            ),
          ),
          FadeInWidget(
            delay: const Duration(milliseconds: 200),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: GradientBorderCard(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  children: [
                    Text(
                      'I\'m currently open to new opportunities and interesting projects. Whether you have a question or just want to say hi, feel free to reach out!',
                      style: AppTypography.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Wrap(
                      spacing: AppSpacing.lg,
                      runSpacing: AppSpacing.md,
                      alignment: WrapAlignment.center,
                      children: [
                        _ContactButton(
                          icon: FontAwesomeIcons.envelope,
                          label: 'Email Me',
                          sublabel: PortfolioData.email,
                          onTap: () =>
                              _launchUrl('mailto:${PortfolioData.email}'),
                          isPrimary: true,
                        ),
                        _ContactButton(
                          icon: FontAwesomeIcons.phone,
                          label: 'Call Me',
                          sublabel: PortfolioData.phone,
                          onTap: () => _launchUrl('tel:${PortfolioData.phone}'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          // Social links
          FadeInWidget(
            delay: const Duration(milliseconds: 400),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SocialIconButton(
                  icon: FontAwesomeIcons.linkedin,
                  onTap: () => _launchUrl(PortfolioData.linkedin),
                ),
                const SizedBox(width: AppSpacing.lg),
                _SocialIconButton(
                  icon: FontAwesomeIcons.github,
                  onTap: () => _launchUrl(PortfolioData.github),
                ),
                const SizedBox(width: AppSpacing.lg),
                _SocialIconButton(
                  icon: FontAwesomeIcons.twitter,
                  onTap: () => _launchUrl('https://twitter.com'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          // Footer
          FadeInWidget(
            delay: const Duration(milliseconds: 600),
            child: Column(
              children: [
                const Divider(color: AppColors.glassBorder),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  '© 2025 ${PortfolioData.name}. Built with Flutter 💙',
                  style: AppTypography.caption,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Designed & Developed with passion',
                  style: AppTypography.labelSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final String sublabel;
  final VoidCallback onTap;
  final bool isPrimary;

  const _ContactButton({
    required this.icon,
    required this.label,
    required this.sublabel,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  State<_ContactButton> createState() => _ContactButtonState();
}

class _ContactButtonState extends State<_ContactButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.lg,
          ),
          decoration: BoxDecoration(
            gradient: widget.isPrimary || _isHovered
                ? AppColors.primaryGradient
                : null,
            color: widget.isPrimary || _isHovered ? null : AppColors.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: Border.all(
              color: widget.isPrimary || _isHovered
                  ? Colors.transparent
                  : AppColors.glassBorder,
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppColors.primaryStart.withValues(alpha: 0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Column(
            children: [
              FaIcon(
                widget.icon,
                size: 24,
                color: widget.isPrimary || _isHovered
                    ? Colors.white
                    : AppColors.textSecondary,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                widget.label,
                style: AppTypography.labelLarge.copyWith(
                  color: widget.isPrimary || _isHovered
                      ? Colors.white
                      : AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                widget.sublabel,
                style: AppTypography.caption.copyWith(
                  color: widget.isPrimary || _isHovered
                      ? Colors.white.withValues(alpha: 0.8)
                      : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _SocialIconButton({required this.icon, required this.onTap});

  @override
  State<_SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<_SocialIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            gradient: _isHovered ? AppColors.primaryGradient : null,
            color: _isHovered ? null : AppColors.surface,
            shape: BoxShape.circle,
            border: Border.all(
              color: _isHovered ? Colors.transparent : AppColors.glassBorder,
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppColors.primaryStart.withValues(alpha: 0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: FaIcon(
              widget.icon,
              size: 20,
              color: _isHovered ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
