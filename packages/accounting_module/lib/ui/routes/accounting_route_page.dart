import 'package:accounting_module/src/application/chart_of_accounts_service.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/chart_of_account_form_page.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_config.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/chart_of_accounts_page.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/chart_of_accounts_search_page.dart';
import 'package:accounting_module/ui/routes/accounting_route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class AccountingRoutePage {
  const AccountingRoutePage();

  List<RouteBase> get routes {
    return <RouteBase>[
      GoRoute(
        path: AccountingRoutePath.chartOfAccounts,
        name: AccountingRouteName.chartOfAccounts,
        builder: (context, state) {
          final ChartOfAccountsService chartOfAccountsService =
              GetIt.I<ChartOfAccountsService>();
          return BlocProvider(
            create: (_) => ChartOfAccountsBloc(
              chartOfAccountsService: chartOfAccountsService,
            ),
            child: const ChartOfAccountsPage(),
          );
        },
      ),
      GoRoute(
        path: AccountingRoutePath.chartOfAccountsForm,
        name: AccountingRouteName.chartOfAccountsForm,
        pageBuilder: (context, state) {
          final ChartOfAccountFormConfig config =
              state.extra! as ChartOfAccountFormConfig;
          final ChartOfAccountsService chartOfAccountsService =
              GetIt.I<ChartOfAccountsService>();

          return MaterialPage<void>(
            fullscreenDialog: true,
            child: BlocProvider(
              key: ValueKey<String>(
                '${config.mode.name}:${config.chartOfAccount?.code ?? 'new'}',
              ),
              create: (_) => ChartOfAccountFormBloc(
                chartOfAccountsService: chartOfAccountsService,
                config: config,
              ),
              child: const ChartOfAccountFormPage(),
            ),
          );
        },
      ),
      GoRoute(
        path: AccountingRoutePath.chartOfAccountsSearch,
        name: AccountingRouteName.chartOfAccountsSearch,
        pageBuilder: (context, state) {
          return const MaterialPage<void>(
            fullscreenDialog: true,
            child: ChartOfAccountsSearchPage(),
          );
        },
      ),
    ];
  }
}
