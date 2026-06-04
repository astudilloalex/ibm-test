import 'package:flutter/material.dart';

/// Accrue color palette following the design system.
///
/// Usage:
/// ```dart
/// Container(color: AccrueColors.primary)
/// ```
abstract final class AccrueColors {
  // ============================================================
  // Primary Colors
  // ============================================================

  /// Primary brand color - Blue
  static const Color primary = Color(0xFF2563EB);

  /// Primary light variant
  static const Color primaryLight = Color(0xFF3B82F6);

  /// Primary dark variant
  static const Color primaryDark = Color(0xFF1D4ED8);

  /// Primary with low opacity for backgrounds
  static const Color primarySurface = Color(0xFFEFF6FF);

  // ============================================================
  // Secondary Colors
  // ============================================================

  /// Secondary color - Teal/Cyan
  static const Color secondary = Color(0xFF0891B2);

  /// Secondary light variant
  static const Color secondaryLight = Color(0xFF22D3EE);

  /// Secondary dark variant
  static const Color secondaryDark = Color(0xFF0E7490);

  // ============================================================
  // Semantic Colors
  // ============================================================

  /// Success color - Green
  static const Color success = Color(0xFF10B981);

  /// Success light for backgrounds
  static const Color successLight = Color(0xFFD1FAE5);

  /// Warning color - Amber
  static const Color warning = Color(0xFFF59E0B);

  /// Warning light for backgrounds
  static const Color warningLight = Color(0xFFFEF3C7);

  /// Error color - Red
  static const Color error = Color(0xFFEF4444);

  /// Error light for backgrounds
  static const Color errorLight = Color(0xFFFEE2E2);

  /// Info color - Blue
  static const Color info = Color(0xFF3B82F6);

  /// Info light for backgrounds
  static const Color infoLight = Color(0xFFDBEAFE);

  // ============================================================
  // Neutral Colors
  // ============================================================

  /// Pure white
  static const Color white = Color(0xFFFFFFFF);

  /// Background color - Light gray
  static const Color background = Color(0xFFF8FAFC);

  /// Surface color - White/Light
  static const Color surface = Color(0xFFFFFFFF);

  /// Card background
  static const Color cardBackground = Color(0xFFFFFFFF);

  /// Border color
  static const Color border = Color(0xFFE2E8F0);

  /// Divider color
  static const Color divider = Color(0xFFE5E7EB);

  // ============================================================
  // Text Colors
  // ============================================================

  /// Primary text color - Dark gray
  static const Color textPrimary = Color(0xFF1F2937);

  /// Secondary text color - Medium gray
  static const Color textSecondary = Color(0xFF6B7280);

  /// Tertiary/disabled text color - Light gray
  static const Color textTertiary = Color(0xFF9CA3AF);

  /// Text on primary color
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ============================================================
  // Plan Badge Colors
  // ============================================================

  /// Basic plan badge color
  static const Color planBasic = Color(0xFF2563EB);

  /// Professional plan badge color
  static const Color planProfessional = Color(0xFF7C3AED);

  /// Enterprise plan badge color
  static const Color planEnterprise = Color(0xFFDC2626);

  /// Premium plan badge color
  static const Color planPremium = Color(0xFF10B981);

  // ============================================================
  // Icon Colors
  // ============================================================

  /// Icon color for sales/revenue
  static const Color iconSales = Color(0xFF10B981);

  /// Icon color for expenses
  static const Color iconExpenses = Color(0xFFF59E0B);

  /// Icon color for invoices
  static const Color iconInvoices = Color(0xFF3B82F6);

  /// Icon color for balance
  static const Color iconBalance = Color(0xFF6366F1);

  // ============================================================
  // Shadows
  // ============================================================

  /// Light shadow color
  static const Color shadowLight = Color(0x0A000000);

  /// Medium shadow color
  static const Color shadowMedium = Color(0x1A000000);

  // ============================================================
  // Custom colors
  // ============================================================

  /// Ghost white color
  static const Color ghostWhite = Color(0xFFF8FAFC);

  /// Manatee color
  static const Color manatee = Color(0xFF9E9E9E);

  /// Glitter color
  static const Color glitter = Color(0xFFDBEAFE);

  /// Papaya whip color
  static const Color papayaWhip = Color(0xFFFFEDD5);

  /// Palatine blue coor
  static const Color palatineBlue = Color(0xFF2152D9);

  /// Sinopia color
  static const Color sinopia = Color(0xFFC2410C);

  /// Slate 200 color
  static const Color slate200 = Color(0xFFE2E8F0);
}
