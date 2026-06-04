import 'package:accrue_ui/src/colors/accrue_colors.dart';
import 'package:accrue_ui/src/spacing/accrue_spacing.dart';
import 'package:accrue_ui/src/widgets/app_bar/accrue_app_bar.dart';
import 'package:accrue_ui/src/widgets/sidebar/accrue_sidebar_item.dart';
import 'package:flutter/material.dart';

/// A presentational sidebar widget for the Accrue design system.
///
/// Displays a vertical navigation list with optional icons, a header slot,
/// and optional bottom items. Follows the Accrue design tokens.
///
/// Usage:
/// ```dart
/// AccrueSidebar(
///   header: MyCompanyHeader(),
///   items: [
///     AccrueNavItem(label: 'Dashboard', icon: Icons.home, isSelected: true),
///     AccrueNavItem(label: 'Reportes', icon: Icons.bar_chart, isSelected: false),
///   ],
///   bottomItems: [
///     AccrueNavItem(label: 'Configuración', icon: Icons.settings, isSelected: false),
///     AccrueNavItem(label: 'Ayuda', icon: Icons.help_outline, isSelected: false),
///   ],
/// )
/// ```
class AccrueSidebar extends StatelessWidget {
  const AccrueSidebar({
    super.key,
    this.header,
    this.items = const [],
    this.bottomItems = const [],
    this.width = 260,
    this.backgroundColor,
  });

  /// Optional header widget displayed at the top of the sidebar.
  final Widget? header;

  /// Main navigation items.
  final List<AccrueNavItem> items;

  /// Items displayed at the bottom of the sidebar (e.g. settings, help).
  final List<AccrueNavItem> bottomItems;

  /// Width of the sidebar.
  final double width;

  /// Background color of the sidebar.
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: backgroundColor ?? AccrueColors.surface,
        border: const Border(
          right: BorderSide(color: AccrueColors.border),
        ),
      ),
      child: Column(
        children: [
          // Header
          if (header != null) header!,

          // Main nav items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(
                vertical: AccrueSpacing.sm,
                horizontal: AccrueSpacing.sm,
              ),
              children:
                  items.map((item) => AccrueSidebarItem(item: item)).toList(),
            ),
          ),

          // Bottom items
          if (bottomItems.isNotEmpty) ...[
            const Divider(
              height: 1,
              color: AccrueColors.border,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AccrueSpacing.sm,
                horizontal: AccrueSpacing.sm,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: bottomItems
                    .map((item) => AccrueSidebarItem(item: item))
                    .toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
