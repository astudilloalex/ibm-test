/// Accrue spacing constants following an 8px grid system.
///
/// Usage:
/// ```dart
/// Padding(padding: EdgeInsets.all(AccrueSpacing.md))
/// SizedBox(height: AccrueSpacing.lg)
/// ```
abstract final class AccrueSpacing {
  // ============================================================
  // Base Spacing Values (8px grid)
  // ============================================================

  /// 0px
  static const double none = 0;

  /// 2px - Micro spacing
  static const double xxs = 2;

  /// 4px - Extra extra small
  static const double xs = 4;

  /// 8px - Small
  static const double sm = 8;

  /// 12px - Medium small
  static const double md = 12;

  /// 16px - Medium
  static const double lg = 16;

  /// 20px - Medium large
  static const double xl = 20;

  /// 24px - Large
  static const double xxl = 24;

  /// 32px - Extra large
  static const double xxxl = 32;

  /// 40px - Extra extra large
  static const double xxxxl = 40;

  /// 48px - Huge
  static const double huge = 48;

  /// 64px - Massive
  static const double massive = 64;

  // ============================================================
  // Component-Specific Spacing
  // ============================================================

  /// Card padding
  static const double cardPadding = 16;

  /// Card content padding (internal)
  static const double cardContentPadding = 12;

  /// Section padding
  static const double sectionPadding = 24;

  /// Page horizontal padding
  static const double pageHorizontalPadding = 24;

  /// Page vertical padding
  static const double pageVerticalPadding = 32;

  /// AppBar horizontal padding
  static const double appBarPadding = 24;

  /// Gap between cards in a grid
  static const double cardGap = 16;

  /// Gap between sections
  static const double sectionGap = 24;

  /// Button horizontal padding
  static const double buttonHorizontalPadding = 24;

  /// Button vertical padding
  static const double buttonVerticalPadding = 12;

  /// Icon with text gap
  static const double iconTextGap = 8;

  /// Input field padding
  static const double inputPadding = 12;

  // ============================================================
  // Border Radius
  // ============================================================

  /// No radius
  static const double radiusNone = 0;

  /// Small radius - 4px
  static const double radiusSm = 4;

  /// Medium radius - 8px
  static const double radiusMd = 8;

  /// Large radius - 12px
  static const double radiusLg = 12;

  /// Extra large radius - 16px
  static const double radiusXl = 16;

  /// Full/pill radius - 999px
  static const double radiusFull = 999;

  /// Card radius
  static const double cardRadius = 12;

  /// Button radius
  static const double buttonRadius = 8;

  /// Badge radius
  static const double badgeRadius = 6;

  /// Input radius
  static const double inputRadius = 8;

  // ============================================================
  // Shadows / Elevation
  // ============================================================

  /// No elevation
  static const double elevationNone = 0;

  /// Small elevation
  static const double elevationSm = 2;

  /// Medium elevation
  static const double elevationMd = 4;

  /// Large elevation
  static const double elevationLg = 8;

  /// Extra large elevation
  static const double elevationXl = 16;
}
