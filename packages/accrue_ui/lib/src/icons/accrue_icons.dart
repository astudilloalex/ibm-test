import 'package:flutter/material.dart';

/// Accrue icon constants and helper methods.
///
/// Uses Material Icons as base. Can be extended with custom icons.
///
/// Usage:
/// ```dart
/// Icon(AccrueIcons.home)
/// AccrueIcons.iconWidget(AccrueIcons.sales, color: Colors.green)
/// ```
abstract final class AccrueIcons {
  const AccrueIcons._();
  // ============================================================
  // Navigation Icons
  // ============================================================

  /// Home/Dashboard icon
  static const IconData home = Icons.home_outlined;

  /// Home filled
  static const IconData homeFilled = Icons.home;

  /// Reports icon
  static const IconData reports = Icons.bar_chart_outlined;

  /// Reports filled
  static const IconData reportsFilled = Icons.bar_chart;

  /// Finances icon
  static const IconData finances = Icons.account_balance_wallet_outlined;

  /// Finances filled
  static const IconData financesFilled = Icons.account_balance_wallet;

  /// Settings/Configuration icon
  static const IconData settings = Icons.settings_outlined;

  /// Settings filled
  static const IconData settingsFilled = Icons.settings;

  /// Help icon
  static const IconData help = Icons.help_outline;

  /// Help filled
  static const IconData helpFilled = Icons.help;

  // ============================================================
  // Financial Icons
  // ============================================================

  /// Sales icon
  static const IconData sales = Icons.trending_up;

  /// Expenses icon
  static const IconData expenses = Icons.receipt_long_outlined;

  /// Invoices icon
  static const IconData invoices = Icons.description_outlined;

  /// Balance icon
  static const IconData balance = Icons.account_balance_outlined;

  /// Money/Currency icon
  static const IconData money = Icons.attach_money;

  /// Transaction icon
  static const IconData transaction = Icons.swap_horiz;

  // ============================================================
  // Company Icons
  // ============================================================

  /// Company/Building icon
  static const IconData company = Icons.business_outlined;

  /// Company filled
  static const IconData companyFilled = Icons.business;

  /// Add company icon
  static const IconData addCompany = Icons.add_business_outlined;

  /// Organization icon
  static const IconData organization = Icons.corporate_fare_outlined;

  // ============================================================
  // User Icons
  // ============================================================

  /// User/Person icon
  static const IconData user = Icons.person_outline;

  /// User filled
  static const IconData userFilled = Icons.person;

  /// Users/People icon
  static const IconData users = Icons.people_outline;

  /// Users filled
  static const IconData usersFilled = Icons.people;

  /// Add user icon
  static const IconData addUser = Icons.person_add_outlined;

  // ============================================================
  // Action Icons
  // ============================================================

  /// Add/Create icon
  static const IconData add = Icons.add;

  /// Edit icon
  static const IconData edit = Icons.edit_outlined;

  /// Delete icon
  static const IconData delete = Icons.delete_outline;

  /// Search icon
  static const IconData search = Icons.search;

  /// Filter icon
  static const IconData filter = Icons.filter_list;

  /// More/Menu icon
  static const IconData more = Icons.more_vert;

  /// Close icon
  static const IconData close = Icons.close;

  /// Check/Done icon
  static const IconData check = Icons.check;

  /// Chevron down icon
  static const IconData chevronDown = Icons.keyboard_arrow_down;

  /// Chevron right icon
  static const IconData chevronRight = Icons.chevron_right;

  /// Arrow forward icon
  static const IconData arrowForward = Icons.arrow_forward;

  /// Refresh icon
  static const IconData refresh = Icons.refresh;

  // ============================================================
  // Status Icons
  // ============================================================

  /// Success/Check circle icon
  static const IconData success = Icons.check_circle;

  /// Success outlined
  static const IconData successOutlined = Icons.check_circle_outline;

  /// Warning icon
  static const IconData warning = Icons.warning_amber;

  /// Error icon
  static const IconData error = Icons.error;

  /// Error outlined
  static const IconData errorOutlined = Icons.error_outline;

  /// Info icon
  static const IconData info = Icons.info;

  /// Info outlined
  static const IconData infoOutlined = Icons.info_outline;

  // ============================================================
  // Feature Icons
  // ============================================================

  /// Reports/Analytics feature
  static const IconData featureReports = Icons.insert_chart_outlined;

  /// Invoicing feature
  static const IconData featureInvoicing = Icons.receipt_outlined;

  /// Guides/Learning feature
  static const IconData featureGuides = Icons.lightbulb_outline;

  /// Security feature
  static const IconData featureSecurity = Icons.security;

  /// Support feature
  static const IconData featureSupport = Icons.support_agent;

  /// Management feature
  static const IconData featureManagement = Icons.dashboard_outlined;

  // ============================================================
  // Plan Icons
  // ============================================================

  /// Plan/Subscription icon
  static const IconData plan = Icons.workspace_premium_outlined;

  /// Plan filled
  static const IconData planFilled = Icons.workspace_premium;

  /// Upgrade icon
  static const IconData upgrade = Icons.upgrade;

  /// Star icon (for premium features)
  static const IconData star = Icons.star_outline;

  /// Star filled
  static const IconData starFilled = Icons.star;

  // ============================================================
  // Misc Icons
  // ============================================================

  /// Calendar icon
  static const IconData calendar = Icons.calendar_today_outlined;

  /// Clock/Time icon
  static const IconData clock = Icons.access_time;

  /// Notification icon
  static const IconData notification = Icons.notifications_outlined;

  /// Notification filled
  static const IconData notificationFilled = Icons.notifications;

  /// Link icon
  static const IconData link = Icons.link;

  /// External link icon
  static const IconData externalLink = Icons.open_in_new;

  /// Download icon
  static const IconData download = Icons.download;

  /// Upload icon
  static const IconData upload = Icons.upload;

  /// Clipboard icon
  static const IconData clipboard = Icons.content_paste;

  // ============================================================
  // Helper Methods
  // ============================================================

  /// Creates a styled icon widget with consistent sizing
  static Widget iconWidget(
    IconData icon, {
    Color? color,
    double size = 24,
  }) {
    return Icon(
      icon,
      color: color,
      size: size,
    );
  }

  /// Creates an icon in a circular container
  static Widget circleIcon(
    IconData icon, {
    required Color backgroundColor,
    Color iconColor = Colors.white,
    double size = 40,
    double iconSize = 20,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: iconSize,
      ),
    );
  }

  /// Creates an icon in a rounded square container
  static Widget squareIcon(
    IconData icon, {
    required Color backgroundColor,
    Color iconColor = Colors.white,
    double size = 40,
    double iconSize = 20,
    double borderRadius = 8,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: iconSize,
      ),
    );
  }
}
