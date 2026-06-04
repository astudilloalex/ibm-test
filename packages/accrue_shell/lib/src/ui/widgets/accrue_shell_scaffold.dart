// ignore_for_file: implementation_imports
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_shell/src/application/bloc/shell_bloc.dart';
import 'package:accrue_shell/src/application/bloc/shell_state.dart';
import 'package:accrue_shell/src/ui/widgets/components/shell_app_bar.dart';
import 'package:accrue_shell/src/ui/widgets/components/shell_drawer.dart';
import 'package:accrue_shell/src/ui/widgets/components/shell_footer.dart';
import 'package:accrue_shell/src/ui/widgets/components/shell_sidebar.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A scaffold widget that provides the standard Accrue app layout.
///
/// This widget connects to [ShellBloc] to display:
/// - App bar with navigation, user info, and company selector
/// - Responsive sidebar (desktop) or drawer (mobile/tablet)
/// - Body content (child)
/// - Footer with copyright and links
///
/// The sidebar/drawer is only visible when a company is selected.
///
/// Usage:
/// ```dart
/// BlocProvider(
///   create: (_) => ShellBloc()..add(InitShellEvent(...)),
///   child: AccrueShellScaffold(
///     logoWidget: Image.asset('assets/logo.png'),
///     navItems: [...],
///     body: YourPageContent(),
///   ),
/// )
/// ```
class AccrueShellScaffold extends StatelessWidget {
  const AccrueShellScaffold({
    super.key,
    required this.body,
    this.logoWidget,
    this.navItems = const [],
    this.sidebarBottomItems = const [],
    this.onHelpTap,
    this.onUserTap,
    this.onPlanTap,
    this.onCompanyChanged,
    this.onAddCompanyTap,
    this.showAddCompanyOption = false,
    this.showFooter = true,
    this.copyrightText,
    this.footerLinks = const [],
    this.appBarTrailing,
    this.footerTrailing,
    this.backgroundColor,
  });

  /// The main body content of the scaffold.
  final Widget body;

  /// Logo widget for the app bar.
  final Widget? logoWidget;

  /// Navigation items for the sidebar/drawer and app bar.
  final List<AccrueNavItem> navItems;

  /// Navigation items displayed at the bottom of the sidebar/drawer.
  final List<AccrueNavItem> sidebarBottomItems;

  /// Callback when help button is tapped.
  final VoidCallback? onHelpTap;

  /// Callback when user section is tapped.
  final VoidCallback? onUserTap;

  /// Callback when plan badge is tapped.
  final VoidCallback? onPlanTap;

  /// Callback when a company is selected.
  final ValueChanged<CompanySelectorItem>? onCompanyChanged;

  /// Callback when add company option is tapped.
  final VoidCallback? onAddCompanyTap;

  /// Whether to show the add company option in selector.
  final bool showAddCompanyOption;

  /// Whether to show the footer.
  final bool showFooter;

  /// Copyright text for the footer.
  final String? copyrightText;

  /// Links for the footer.
  final List<AccrueFooterLink> footerLinks;

  /// Trailing widget for the app bar.
  final Widget? appBarTrailing;

  /// Trailing widget for the footer.
  final Widget? footerTrailing;

  /// Background color for the scaffold.
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShellBloc, ShellState>(
      builder: (context, state) {
        final hasCompany = state.activeCompany != null;

        return LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop =
                constraints.maxWidth >= AccrueBreakpoints.desktopMin;
            final showSidebar = hasCompany && isDesktop;
            final showDrawer = hasCompany && !isDesktop;

            return Scaffold(
              backgroundColor: backgroundColor ?? AccrueColors.background,
              drawer: showDrawer
                  ? ShellDrawer(
                      state: state,
                      navItems: navItems,
                      bottomItems: sidebarBottomItems,
                      logoWidget: logoWidget,
                    )
                  : null,
              body: GradientBackground(
                child: Row(
                  children: [
                    // Desktop sidebar
                    if (showSidebar)
                      ShellSidebar(
                        state: state,
                        navItems: navItems,
                        bottomItems: sidebarBottomItems,
                        logoWidget: logoWidget,
                      ),

                    // Main content area
                    Expanded(
                      child: Column(
                        children: [
                          // App Bar
                          Builder(
                            builder: (innerContext) {
                              return ShellAppBar(
                                state: state,
                                logoWidget: logoWidget,
                                navItems: navItems,
                                onHelpTap: onHelpTap,
                                onUserTap: onUserTap,
                                onPlanTap: onPlanTap,
                                onCompanyChanged: onCompanyChanged,
                                onAddCompanyTap: onAddCompanyTap,
                                showAddCompanyOption: showAddCompanyOption,
                                appBarTrailing: appBarTrailing,
                                // Show nav items only when there is no
                                // sidebar/drawer navigation taking over.
                                showNavItems:
                                    hasCompany && !showSidebar && !showDrawer,
                                // Show hamburger menu on mobile/tablet when company is selected
                                onMenuTap: showDrawer
                                    ? () =>
                                          Scaffold.of(innerContext).openDrawer()
                                    : null,
                              );
                            },
                          ),

                          // Body
                          Expanded(child: body),

                          // Footer
                          if (showFooter)
                            ShellFooter(
                              copyrightText:
                                  copyrightText ??
                                  '© ${DateTime.now().year} Accrue',
                              footerLinks: footerLinks,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
