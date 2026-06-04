import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_shell/accrue_shell.dart';
import 'package:accrue_storage/accrue_storage.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:subscription_module/subscription_module.dart';

class ShellRoutePage extends StatelessWidget {
  const ShellRoutePage({super.key, required this.child, required this.state});

  final Widget child;
  final GoRouterState state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return BlocProvider(
      create: (context) => ShellBloc(
        subscriptionService: GetIt.instance<SubscriptionService>(),
        roleService: GetIt.instance<RoleService>(),
        secureStorageService: GetIt.instance<SecureStorageService>(),
      ),
      child: BlocListener<ShellBloc, ShellState>(
        listenWhen: (previous, current) {
          return previous.activeCompany != current.activeCompany ||
              previous.companies != current.companies;
        },
        listener: (context, shellState) {
          final String? companyCodeInUrl = state.pathParameters['companyCode'];

          // 1. Sync state to URL
          if (shellState.activeCompany != null &&
              shellState.activeCompany?.code != companyCodeInUrl) {
            context.goNamed(
              AccrueRouteName.dashboard,
              pathParameters: {'companyCode': shellState.activeCompany!.code},
            );
          }

          // 2. Deep Linking
          if (companyCodeInUrl != null &&
              shellState.activeCompany == null &&
              shellState.companies.isNotEmpty) {
            final company = shellState.companies.firstWhereOrNull(
              (c) => c.code == companyCodeInUrl,
            );
            if (company != null) {
              context.read<ShellBloc>().add(
                ChangeActiveCompanyEvent(company: company),
              );
            }
          }
        },
        child: AccrueShellScaffold(
          logoWidget: Text(
            l10n.appName,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
          ),
          navItems: _buildNavItems(context: context, state: state, l10n: l10n),
          body: child,
        ),
      ),
    );
  }

  List<AccrueNavItem> _buildNavItems({
    required BuildContext context,
    required GoRouterState state,
    required AppLocalizations l10n,
  }) {
    final bool isDashboardSelected = state.uri.path.contains('/dashboard');
    final bool isChartOfAccountsSelected = state.uri.path.contains(
      AccrueRoutePath.chartOfAccounts,
    );
    final bool isWorkspaceSelectSelected =
        state.uri.path == AccrueRoutePath.workspaceSelect;
    final bool isWorkspaceCreateSelected =
        state.uri.path == AccrueRoutePath.workspaceCreateCompany;
    final bool isSubscriptionPlansSelected =
        state.uri.path == AccrueRoutePath.subscriptionPlans;

    return <AccrueNavItem>[
      AccrueNavItem(
        label: l10n.general,
        icon: AccrueIcons.home,
        isSelected: isDashboardSelected,
        isExpanded: isDashboardSelected,
        children: <AccrueNavItem>[
          AccrueNavItem(
            label: l10n.dashboard,
            isSelected: isDashboardSelected,
            onTap: () => _goToDashboard(context, state),
          ),
        ],
      ),
      AccrueNavItem(
        label: l10n.accounting,
        icon: AccrueIcons.finances,
        isSelected: isChartOfAccountsSelected,
        isExpanded: isChartOfAccountsSelected,
        children: <AccrueNavItem>[
          AccrueNavItem(
            label: l10n.chartOfAccounts,
            isSelected: isChartOfAccountsSelected,
            onTap: () => _goToChartOfAccounts(context, state),
          ),
        ],
      ),
      AccrueNavItem(
        label: l10n.workspace,
        icon: AccrueIcons.company,
        isSelected: isWorkspaceSelectSelected || isWorkspaceCreateSelected,
        isExpanded: isWorkspaceSelectSelected || isWorkspaceCreateSelected,
        onTap: () => context.goNamed(AccrueRouteName.workspaceSelect),
        children: <AccrueNavItem>[
          AccrueNavItem(
            label: l10n.selectCompany,
            isSelected: isWorkspaceSelectSelected,
            onTap: () => context.goNamed(AccrueRouteName.workspaceSelect),
          ),
          AccrueNavItem(
            label: l10n.createCompany,
            isSelected: isWorkspaceCreateSelected,
            onTap: () =>
                context.goNamed(AccrueRouteName.workspaceCreateCompany),
          ),
        ],
      ),
      AccrueNavItem(
        label: l10n.subscription,
        icon: AccrueIcons.plan,
        isSelected: isSubscriptionPlansSelected,
        isExpanded: isSubscriptionPlansSelected,
        onTap: () => context.goNamed(AccrueRouteName.subscriptionPlans),
        children: <AccrueNavItem>[
          AccrueNavItem(
            label: l10n.plans,
            isSelected: isSubscriptionPlansSelected,
            onTap: () => context.goNamed(AccrueRouteName.subscriptionPlans),
          ),
        ],
      ),
    ];
  }

  Future<void> _goToDashboard(BuildContext context, GoRouterState state) async {
    await _goToCompanyScopedRoute(
      context,
      state,
      routeName: AccrueRouteName.dashboard,
    );
  }

  Future<void> _goToChartOfAccounts(
    BuildContext context,
    GoRouterState state,
  ) async {
    await _goToCompanyScopedRoute(
      context,
      state,
      routeName: AccrueRouteName.chartOfAccounts,
    );
  }

  Future<void> _goToCompanyScopedRoute(
    BuildContext context,
    GoRouterState state, {
    required String routeName,
  }) async {
    final String? companyCode =
        state.pathParameters['companyCode'] ??
        await GetIt.instance<SecureStorageService>().getCompanyCode();

    if (companyCode == null || companyCode.isEmpty) {
      if (context.mounted) context.goNamed(AccrueRouteName.workspaceSelect);
      return;
    }

    if (context.mounted) {
      context.goNamed(
        routeName,
        pathParameters: <String, String>{'companyCode': companyCode},
      );
    }
  }
}
