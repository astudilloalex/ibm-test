import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_shell/src/application/bloc/shell_state.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

/// Shell sidebar component that connects [AccrueSidebar] with [ShellState].
///
/// Builds the sidebar header from the active company and renders
/// the navigation items. Only renders content when a company is selected.
class ShellSidebar extends StatelessWidget {
  const ShellSidebar({
    super.key,
    required this.state,
    required this.navItems,
    this.bottomItems = const [],
    this.logoWidget,
  });

  /// The current shell state.
  final ShellState state;

  /// Main navigation items for the sidebar.
  final List<AccrueNavItem> navItems;

  /// Bottom navigation items (e.g. settings, help).
  final List<AccrueNavItem> bottomItems;

  /// Optional logo widget for the sidebar header.
  final Widget? logoWidget;

  @override
  Widget build(BuildContext context) {
    // Don't render if no company is selected
    if (state.activeCompany == null) return const SizedBox.shrink();

    return AccrueSidebar(
      header: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AccrueSpacing.lg,
          vertical: 11.5,
        ),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AccrueColors.border)),
        ),
        child: Row(
          children: [
            // Company avatar
            const CircleAvatar(
              radius: 20,
              backgroundColor: AccrueColors.primarySurface,
              child: Icon(
                AccrueIcons.company,
                size: 20,
                color: AccrueColors.primary,
              ),
            ),
            const SizedBox(width: AccrueSpacing.md),

            // Company info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppLocalizations.of(context)!.appName,
                    style: AccrueTypography.titleSmall.copyWith(
                      fontWeight: AccrueTypography.semiBold,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: AccrueSpacing.xxs),
                  Text(
                    state.roles.firstOrNull?.name ?? '',
                    style: AccrueTypography.caption,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      items: navItems,
      bottomItems: bottomItems,
    );
  }
}
