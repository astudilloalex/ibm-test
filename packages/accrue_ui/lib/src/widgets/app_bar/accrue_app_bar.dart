import 'package:accrue_ui/src/colors/accrue_colors.dart';
import 'package:accrue_ui/src/icons/accrue_icons.dart';
import 'package:accrue_ui/src/spacing/accrue_spacing.dart';
import 'package:accrue_ui/src/typography/accrue_typography.dart';
import 'package:flutter/material.dart';

/// A navigation item for the [AccrueAppBar].
class AccrueNavItem {
  const AccrueNavItem({
    required this.label,
    required this.isSelected,
    this.icon,
    this.onTap,
    this.children = const <AccrueNavItem>[],
    this.isExpanded = false,
    this.onExpandToggle,
  });

  /// The label text for the navigation item.
  final String label;

  /// Whether this item is currently selected.
  final bool isSelected;

  /// Optional icon for the navigation item.
  final IconData? icon;

  /// Callback when the item is tapped.
  final VoidCallback? onTap;

  /// Nested navigation items displayed under this item in hierarchical menus.
  final List<AccrueNavItem> children;

  /// Whether this item should render expanded by default.
  final bool isExpanded;

  /// Optional callback when this item's expanded state changes.
  final ValueChanged<bool>? onExpandToggle;

  /// Whether this item contains child navigation items.
  bool get hasChildren => children.isNotEmpty;

  /// Whether any descendant item is currently selected.
  bool get hasSelectedDescendant =>
      children.any((child) => child.isSelected || child.hasSelectedDescendant);
}

/// User information displayed in the [AccrueAppBar].
class AccrueAppBarUser {
  const AccrueAppBarUser({
    required this.displayName,
    this.photoUrl,
    this.onTap,
  });

  /// The user's display name.
  final String displayName;

  /// Optional URL to the user's profile photo.
  final String? photoUrl;

  /// Callback when the user area is tapped.
  final VoidCallback? onTap;
}

/// Accrue AppBar - A pure presentational navigation bar.
///
/// This widget uses slots/callbacks for all data. It has no BLoC dependencies.
///
/// Usage:
/// ```dart
/// AccrueAppBar(
///   logoWidget: Image.asset('assets/logo.png'),
///   navItems: [
///     AccrueNavItem(label: 'Inicio', isSelected: true),
///     AccrueNavItem(label: 'Reportes', isSelected: false, onTap: () {}),
///   ],
///   user: AccrueAppBarUser(displayName: 'María Gómez'),
///   onHelpTap: () {},
/// )
/// ```
class AccrueAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AccrueAppBar({
    super.key,
    this.logoWidget,
    this.leading,
    this.navItems = const [],
    this.user,
    this.onHelpTap,
    this.trailing,
    this.height = 64,
    this.backgroundColor,
    this.showBorder = true,
  });

  /// Widget to display as the logo (usually an Image or Text).
  final Widget? logoWidget;

  /// Optional leading widget (e.g. hamburger menu button on mobile).
  final Widget? leading;

  /// Navigation items displayed in the center of the app bar.
  final List<AccrueNavItem> navItems;

  /// User information displayed on the right side.
  final AccrueAppBarUser? user;

  /// Callback when the help button is tapped.
  final VoidCallback? onHelpTap;

  /// Optional trailing widget (displayed after user info).
  final Widget? trailing;

  /// Height of the app bar.
  final double height;

  /// Background color of the app bar.
  final Color? backgroundColor;

  /// Whether to show a bottom border.
  final bool showBorder;

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? AccrueColors.surface,
        border: showBorder
            ? const Border(
                bottom: BorderSide(
                  color: AccrueColors.border,
                ),
              )
            : null,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AccrueSpacing.appBarPadding,
      ),
      child: Row(
        children: [
          // Leading slot (e.g. hamburger menu)
          if (leading != null) ...[
            leading!,
            const SizedBox(width: AccrueSpacing.md),
          ],

          // Logo slot
          if (logoWidget != null) ...[
            logoWidget!,
            const SizedBox(width: AccrueSpacing.xxxl),
          ],

          // Navigation items
          if (navItems.isNotEmpty) ...[
            Expanded(
              child: Row(
                children: navItems.map(_buildNavItem).toList(),
              ),
            ),
          ] else
            const Spacer(),

          // Help button
          if (onHelpTap != null) ...[
            _HelpButton(onTap: onHelpTap!),
            const SizedBox(width: AccrueSpacing.lg),
          ],

          // User slot
          if (user != null) _UserSection(user: user!),

          // Trailing slot
          if (trailing != null) ...[
            const SizedBox(width: AccrueSpacing.md),
            trailing!,
          ],
        ],
      ),
    );
  }

  Widget _buildNavItem(AccrueNavItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AccrueSpacing.md),
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(AccrueSpacing.radiusSm),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AccrueSpacing.sm,
            vertical: AccrueSpacing.xs,
          ),
          decoration: BoxDecoration(
            border: item.isSelected
                ? const Border(
                    bottom: BorderSide(
                      color: AccrueColors.primary,
                      width: 2,
                    ),
                  )
                : null,
          ),
          child: Text(
            item.label,
            style: AccrueTypography.labelLarge.copyWith(
              color: item.isSelected
                  ? AccrueColors.primary
                  : AccrueColors.textSecondary,
              fontWeight: item.isSelected
                  ? AccrueTypography.semiBold
                  : AccrueTypography.regular,
            ),
          ),
        ),
      ),
    );
  }
}

class _HelpButton extends StatelessWidget {
  const _HelpButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AccrueSpacing.radiusSm),
      child: Padding(
        padding: const EdgeInsets.all(AccrueSpacing.xs),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Ayuda',
              style: AccrueTypography.labelMedium.copyWith(
                color: AccrueColors.textSecondary,
              ),
            ),
            const SizedBox(width: AccrueSpacing.xs),
            const Icon(
              AccrueIcons.help,
              size: 18,
              color: AccrueColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

class _UserSection extends StatelessWidget {
  const _UserSection({required this.user});

  final AccrueAppBarUser user;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: user.onTap,
      borderRadius: BorderRadius.circular(AccrueSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AccrueSpacing.sm,
          vertical: AccrueSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Avatar
            CircleAvatar(
              radius: 16,
              backgroundColor: AccrueColors.primarySurface,
              backgroundImage:
                  user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
              child: user.photoUrl == null
                  ? Text(
                      _getInitials(user.displayName),
                      style: AccrueTypography.labelSmall.copyWith(
                        color: AccrueColors.primary,
                        fontWeight: AccrueTypography.semiBold,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: AccrueSpacing.sm),
            // Name
            Text(
              user.displayName,
              style: AccrueTypography.labelMedium.copyWith(
                color: AccrueColors.textPrimary,
              ),
            ),
            const SizedBox(width: AccrueSpacing.xs),
            // Dropdown arrow
            const Icon(
              AccrueIcons.chevronDown,
              size: 20,
              color: AccrueColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }
}
