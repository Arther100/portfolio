/// App Spacing - Vijay Arther Portfolio
///
/// Consistent spacing tokens for uniform layouts.
library;

class AppSpacing {
  AppSpacing._();

  // Base spacing unit (4px)
  static const double unit = 4.0;

  // Spacing Scale
  static const double xxs = unit; // 4
  static const double xs = unit * 2; // 8
  static const double sm = unit * 3; // 12
  static const double md = unit * 4; // 16
  static const double lg = unit * 6; // 24
  static const double xl = unit * 8; // 32
  static const double xxl = unit * 12; // 48
  static const double xxxl = unit * 16; // 64
  static const double huge = unit * 24; // 96

  // Section Spacing
  static const double sectionVertical = xxl;
  static const double sectionHorizontal = lg;

  // Card Spacing
  static const double cardPadding = lg;
  static const double cardMargin = md;
  static const double cardGap = md;

  // Content Spacing
  static const double contentGap = md;
  static const double itemGap = sm;
  static const double inlineGap = xs;

  // Border Radius
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusRound = 100.0;

  // Max Content Width
  static const double maxContentWidth = 1200.0;
  static const double maxCardWidth = 400.0;
  static const double maxTextWidth = 700.0;

  // Screen Breakpoints
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 900.0;
  static const double desktopBreakpoint = 1200.0;
}
