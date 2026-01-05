/// Home Screen - Main scrollable portfolio page
library;

import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../features/chatbot/chatbot_widget.dart';
import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/experience_section.dart';
import 'sections/projects_section.dart';
import 'sections/skills_section.dart';
import 'sections/education_section.dart';
import 'sections/contact_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > 400 && !_showBackToTop) {
      setState(() => _showBackToTop = true);
    } else if (_scrollController.offset <= 400 && _showBackToTop) {
      setState(() => _showBackToTop = false);
    }
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background gradient decoration
          Positioned.fill(child: CustomPaint(painter: _BackgroundPainter())),
          // Main content
          SingleChildScrollView(
            controller: _scrollController,
            child: const Column(
              children: [
                HeroSection(),
                AboutSection(),
                ExperienceSection(),
                ProjectsSection(),
                SkillsSection(),
                EducationSection(),
                ContactSection(),
              ],
            ),
          ),
          // Chatbot
          const ChatbotWidget(),
          // Back to top button
          if (_showBackToTop)
            Positioned(
              left: 24,
              bottom: 24,
              child: _BackToTopButton(onPressed: _scrollToTop),
            ),
        ],
      ),
    );
  }
}

class _BackToTopButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _BackToTopButton({required this.onPressed});

  @override
  State<_BackToTopButton> createState() => _BackToTopButtonState();
}

class _BackToTopButtonState extends State<_BackToTopButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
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
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? AppColors.primaryStart.withValues(alpha: 0.4)
                    : Colors.black.withValues(alpha: 0.2),
                blurRadius: _isHovered ? 15 : 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            Icons.keyboard_arrow_up,
            color: _isHovered ? Colors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Gradient circles for visual interest
    final paint1 = Paint()
      ..shader =
          RadialGradient(
            colors: [
              AppColors.primaryStart.withValues(alpha: 0.1),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.8, size.height * 0.1),
              radius: 300,
            ),
          );

    canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.1), 300, paint1);

    final paint2 = Paint()
      ..shader =
          RadialGradient(
            colors: [
              AppColors.primaryEnd.withValues(alpha: 0.08),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.1, size.height * 0.4),
              radius: 400,
            ),
          );

    canvas.drawCircle(Offset(size.width * 0.1, size.height * 0.4), 400, paint2);

    final paint3 = Paint()
      ..shader =
          RadialGradient(
            colors: [
              AppColors.accent.withValues(alpha: 0.06),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(size.width * 0.9, size.height * 0.7),
              radius: 350,
            ),
          );

    canvas.drawCircle(Offset(size.width * 0.9, size.height * 0.7), 350, paint3);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
