import 'package:accrue_core/i18n/generated/app_localizations.dart';
import 'package:accrue_shell/src/application/bloc/shell_state.dart';
import 'package:accrue_shell/src/ui/widgets/components/shell_app_bar_trailing.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ShellAppBar extends StatelessWidget {
  const ShellAppBar({
    super.key,
    required this.state,
    required this.logoWidget,
    required this.navItems,
    required this.onHelpTap,
    required this.onUserTap,
    required this.onPlanTap,
    required this.onCompanyChanged,
    required this.onAddCompanyTap,
    required this.showAddCompanyOption,
    required this.appBarTrailing,
    this.onMenuTap,
    this.showNavItems = true,
  });

  final ShellState state;
  final Widget? logoWidget;
  final List<AccrueNavItem> navItems;
  final VoidCallback? onHelpTap;
  final VoidCallback? onUserTap;
  final VoidCallback? onPlanTap;
  final ValueChanged<CompanySelectorItem>? onCompanyChanged;
  final VoidCallback? onAddCompanyTap;
  final bool showAddCompanyOption;
  final Widget? appBarTrailing;

  /// Callback when the hamburger menu is tapped (mobile/tablet).
  /// When not null, a menu icon is shown as the leading widget.
  final VoidCallback? onMenuTap;

  /// Whether to display navigation items in the app bar.
  /// Set to false when items are shown in a sidebar/drawer instead.
  final bool showNavItems;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final showTrailing =
        appBarTrailing != null || state.currentSubscription?.plan != null;
    final Widget headerWidget = state.activeCompany == null
        ? (logoWidget ?? Text(l10n.appName))
        : Text(state.activeCompany!.tradename);

    return AccrueAppBar(
      leading: onMenuTap != null
          ? IconButton(
              icon: const Icon(Icons.menu),
              onPressed: onMenuTap,
              tooltip: l10n.menu,
            )
          : null,
      logoWidget: headerWidget,
      navItems: showNavItems ? navItems : const [],
      user: state.user != null
          ? AccrueAppBarUser(
              displayName: state.user!.displayName ?? state.user!.email ?? '',
              photoUrl: state.user!.photoURL,
              onTap: onUserTap,
            )
          : null,
      onHelpTap: showNavItems ? onHelpTap : null,
      trailing: showTrailing
          ? ShellAppBarTrailing(
              currentSubscription: state.currentSubscription,
              appBarTrailing: appBarTrailing,
              onPlanTap: onPlanTap,
            )
          : null,
    );
  }
}
