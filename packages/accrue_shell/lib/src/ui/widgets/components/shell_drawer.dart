import 'package:accrue_shell/src/application/bloc/shell_state.dart';
import 'package:accrue_shell/src/ui/widgets/components/shell_sidebar.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

/// Shell drawer component for mobile/tablet layouts.
///
/// Wraps [ShellSidebar] inside a Material [Drawer] widget,
/// providing swipe-to-close and overlay behavior.
class ShellDrawer extends StatelessWidget {
  const ShellDrawer({
    super.key,
    required this.state,
    required this.navItems,
    this.bottomItems = const [],
    this.logoWidget,
  });

  /// The current shell state.
  final ShellState state;

  /// Main navigation items.
  final List<AccrueNavItem> navItems;

  /// Bottom navigation items.
  final List<AccrueNavItem> bottomItems;

  /// Optional logo widget.
  final Widget? logoWidget;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AccrueColors.surface,
      shape: const RoundedRectangleBorder(),
      child: SafeArea(
        child: ShellSidebar(
          state: state,
          navItems: navItems,
          bottomItems: bottomItems,
          logoWidget: logoWidget,
        ),
      ),
    );
  }
}
