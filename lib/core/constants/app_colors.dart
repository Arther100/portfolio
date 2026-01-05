/// App Color Palette - Vijay Arther Portfolio
/// 
/// Modern dark theme with gradient accents for a professional look.
library;

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Gradient Colors
  static const Color primaryStart = Color(0xFF6366F1); // Indigo
  static const Color primaryEnd = Color(0xFF06B6D4);   // Cyan
  static const Color accent = Color(0xFF8B5CF6);       // Purple
  static const Color accentSecondary = Color(0xFFEC4899); // Pink

  // Background Colors
  static const Color background = Color(0xFF0F0F23);
  static const Color backgroundSecondary = Color(0xFF1A1A2E);
  static const Color backgroundTertiary = Color(0xFF16213E);
  static const Color surface = Color(0xFF1E1E32);
  static const Color surfaceLight = Color(0xFF2A2A40);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB4B4C8);
  static const Color textMuted = Color(0xFF6B6B8A);
  static const Color textAccent = Color(0xFF06B6D4);

  // Glassmorphism Colors
  static const Color glassBackground = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);
  static const Color glassHighlight = Color(0x0DFFFFFF);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Shimmer Colors
  static const Color shimmerBase = Color(0xFF1E1E32);
  static const Color shimmerHighlight = Color(0xFF2A2A40);

  // Project Status Colors
  static const Color statusProduction = Color(0xFF10B981);
  static const Color statusLive = Color(0xFF06B6D4);
  static const Color statusBeta = Color(0xFFF59E0B);
  static const Color statusPilot = Color(0xFF8B5CF6);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryStart, primaryEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [background, backgroundSecondary, backgroundTertiary],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1E1E32), Color(0xFF16213E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentSecondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient shimmerGradient = LinearGradient(
    colors: [shimmerBase, shimmerHighlight, shimmerBase],
    stops: [0.0, 0.5, 1.0],
    begin: Alignment(-1.0, -0.3),
    end: Alignment(1.0, 0.3),
  );
}
