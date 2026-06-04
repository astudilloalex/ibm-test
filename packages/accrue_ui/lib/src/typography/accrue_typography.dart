import 'package:accrue_ui/src/colors/accrue_colors.dart';
import 'package:flutter/material.dart';

/// Accrue typography styles following the design system.
///
/// Usage:
/// ```dart
/// Text('Hello', style: AccrueTypography.headlineLarge)
/// ```
abstract final class AccrueTypography {
  // ============================================================
  // Font Family
  // ============================================================

  /// Primary font family
  static const String fontFamily = 'Inter';

  /// Fallback font families
  static const List<String> fontFamilyFallback = [
    'Roboto',
    'SF Pro Display',
    '-apple-system',
    'BlinkMacSystemFont',
    'sans-serif',
  ];

  // ============================================================
  // Font Weights
  // ============================================================

  /// Regular weight - 400
  static const FontWeight regular = FontWeight.w400;

  /// Medium weight - 500
  static const FontWeight medium = FontWeight.w500;

  /// Semi-bold weight - 600
  static const FontWeight semiBold = FontWeight.w600;

  /// Bold weight - 700
  static const FontWeight bold = FontWeight.w700;

  // ============================================================
  // Display Styles
  // ============================================================

  /// Display large - 57px
  static const TextStyle displayLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 57,
    fontWeight: bold,
    height: 1.12,
    letterSpacing: -0.25,
    color: AccrueColors.textPrimary,
  );

  /// Display medium - 45px
  static const TextStyle displayMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 45,
    fontWeight: bold,
    height: 1.16,
    letterSpacing: 0,
    color: AccrueColors.textPrimary,
  );

  /// Display small - 36px
  static const TextStyle displaySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 36,
    fontWeight: bold,
    height: 1.22,
    letterSpacing: 0,
    color: AccrueColors.textPrimary,
  );

  // ============================================================
  // Headline Styles
  // ============================================================

  /// Headline large - 32px
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: semiBold,
    height: 1.25,
    letterSpacing: 0,
    color: AccrueColors.textPrimary,
  );

  /// Headline medium - 28px
  static const TextStyle headlineMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: semiBold,
    height: 1.29,
    letterSpacing: 0,
    color: AccrueColors.textPrimary,
  );

  /// Headline small - 24px
  static const TextStyle headlineSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: semiBold,
    height: 1.33,
    letterSpacing: 0,
    color: AccrueColors.textPrimary,
  );

  // ============================================================
  // Title Styles
  // ============================================================

  /// Title large - 22px
  static const TextStyle titleLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    fontWeight: semiBold,
    height: 1.27,
    letterSpacing: 0,
    color: AccrueColors.textPrimary,
  );

  /// Title medium - 16px
  static const TextStyle titleMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: medium,
    height: 1.5,
    letterSpacing: 0.15,
    color: AccrueColors.textPrimary,
  );

  /// Title small - 14px
  static const TextStyle titleSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: medium,
    height: 1.43,
    letterSpacing: 0.1,
    color: AccrueColors.textPrimary,
  );

  // ============================================================
  // Body Styles
  // ============================================================

  /// Body large - 16px
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: regular,
    height: 1.5,
    letterSpacing: 0.5,
    color: AccrueColors.textPrimary,
  );

  /// Body medium - 14px
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: regular,
    height: 1.43,
    letterSpacing: 0.25,
    color: AccrueColors.textPrimary,
  );

  /// Body small - 12px
  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: regular,
    height: 1.33,
    letterSpacing: 0.4,
    color: AccrueColors.textSecondary,
  );

  // ============================================================
  // Label Styles
  // ============================================================

  /// Label large - 14px
  static const TextStyle labelLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: medium,
    height: 1.43,
    letterSpacing: 0.1,
    color: AccrueColors.textPrimary,
  );

  /// Label medium - 12px
  static const TextStyle labelMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: medium,
    height: 1.33,
    letterSpacing: 0.5,
    color: AccrueColors.textPrimary,
  );

  /// Label small - 11px
  static const TextStyle labelSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: medium,
    height: 1.45,
    letterSpacing: 0.5,
    color: AccrueColors.textSecondary,
  );

  // ============================================================
  // Special Styles
  // ============================================================

  /// Button text style
  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: semiBold,
    height: 1.43,
    letterSpacing: 0.1,
    color: AccrueColors.textOnPrimary,
  );

  /// Caption style
  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: regular,
    height: 1.33,
    letterSpacing: 0.4,
    color: AccrueColors.textTertiary,
  );

  /// Overline style
  static const TextStyle overline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: medium,
    height: 1.6,
    letterSpacing: 1.5,
    color: AccrueColors.textSecondary,
  );

  /// Money/Currency large style
  static const TextStyle moneyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: bold,
    height: 1.33,
    letterSpacing: 0,
    color: AccrueColors.textPrimary,
  );

  /// Money/Currency medium style
  static const TextStyle moneyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: semiBold,
    height: 1.33,
    letterSpacing: 0,
    color: AccrueColors.textPrimary,
  );

  /// Link style
  static const TextStyle link = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: medium,
    height: 1.43,
    letterSpacing: 0.1,
    color: AccrueColors.primary,
    decoration: TextDecoration.none,
  );
}
