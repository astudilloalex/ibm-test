import 'package:accounting_module/src/application/chart_of_accounts_service.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/chart_of_account_form_page.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_config.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_state.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_accounts_list.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_accounts_page_header.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/chart_of_accounts_search_page.dart';
import 'package:accounting_module/ui/routes/accounting_route_name.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class ChartOfAccountsPage extends StatelessWidget {
  const ChartOfAccountsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ChartOfAccountFormConfig? formConfig = context.select(
      (ChartOfAccountsBloc bloc) => bloc.state.activeFormConfig,
    );
    final bool isSearchOpen = context.select(
      (ChartOfAccountsBloc bloc) => bloc.state.isSearchDrawerOpen,
    );
    return Scaffold(
      backgroundColor: Colors.transparent,
      endDrawerEnableOpenDragGesture: false,
      onEndDrawerChanged: (isOpened) {
        if (!isOpened) {
          context.read<ChartOfAccountsBloc>().add(
            const ChartOfAccountFormDrawerChangedEvent(isOpened: false),
          );
          context.read<ChartOfAccountsBloc>().add(
            const ChartOfAccountsSearchDrawerChangedEvent(isOpened: false),
          );
        }
      },
      endDrawer: isSearchOpen
          ? Drawer(
              width: _drawerWidth(context),
              backgroundColor: AccrueColors.surface,
              shape: const RoundedRectangleBorder(),
              child: ChartOfAccountsSearchPage(
                isDrawer: true,
                onCloseRequested: () => Navigator.of(context).pop(),
              ),
            )
          : formConfig == null
          ? null
          : Drawer(
              width: _drawerWidth(context),
              backgroundColor: AccrueColors.surface,
              shape: const RoundedRectangleBorder(),
              child: _buildFormProvider(
                config: formConfig,
                child: ChartOfAccountFormPage(
                  key: ValueKey<String>(
                    '${formConfig.mode.name}:${formConfig.chartOfAccount?.code ?? 'new'}',
                  ),
                  isDrawer: true,
                  onCloseRequested: () => Navigator.of(context).pop(),
                  onSaved: (account) => context.read<ChartOfAccountsBloc>().add(
                    ChartAccountSavedEvent(account: account),
                  ),
                  onImported: () => context.read<ChartOfAccountsBloc>().add(
                    const InitChartOfAccountsEvent(),
                  ),
                ),
              ),
            ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<ChartOfAccountsBloc, ChartOfAccountsState>(
            listenWhen: (previous, current) =>
                previous.failure != current.failure,
            listener: (context, state) {
              final Failure? failure = state.failure;
              if (failure == null) return;
              AppTopSnackBar.error(
                context,
                message: failure.localizedMessage(
                  AppLocalizations.of(context)!,
                ),
              );
            },
          ),
          BlocListener<ChartOfAccountsBloc, ChartOfAccountsState>(
            listenWhen: (previous, current) =>
                previous.formDrawerRequestId != current.formDrawerRequestId,
            listener: (context, state) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!context.mounted) return;
                Scaffold.of(context).openEndDrawer();
              });
            },
          ),
          BlocListener<ChartOfAccountsBloc, ChartOfAccountsState>(
            listenWhen: (previous, current) =>
                previous.searchDrawerRequestId != current.searchDrawerRequestId,
            listener: (context, state) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!context.mounted) return;
                Scaffold.of(context).openEndDrawer();
              });
            },
          ),
        ],
        child: SafeArea(
          child: Padding(
            padding: context.pageHorizontalPadding,
            child: Column(
              spacing: 16.0,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ChartOfAccountsPageHeader(
                  onNewAccountTap: () => _presentForm(
                    context,
                    const ChartOfAccountFormConfig.create(),
                  ),
                  onImportExcelTap: () => AppTopSnackBar.info(
                    context,
                    message: AppLocalizations.of(context)!.featureAvailableSoon,
                  ),
                  onSearchTap: () => _presentSearch(context),
                ),
                Expanded(
                  child: ChartOfAccountsList(
                    onEditAccountTap: (account) => _presentForm(
                      context,
                      ChartOfAccountFormConfig.edit(account),
                    ),
                    onAddSubaccountTap: (account) => _presentForm(
                      context,
                      ChartOfAccountFormConfig.addSubaccount(account),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormProvider({
    required ChartOfAccountFormConfig config,
    required Widget child,
  }) {
    return BlocProvider(
      key: ValueKey<String>(
        '${config.mode.name}:${config.chartOfAccount?.code ?? 'new'}',
      ),
      create: (_) => ChartOfAccountFormBloc(
        chartOfAccountsService: GetIt.I<ChartOfAccountsService>(),
        config: config,
      ),
      child: child,
    );
  }

  Future<void> _presentForm(
    BuildContext context,
    ChartOfAccountFormConfig config,
  ) async {
    if (context.isMobileScreen || context.isWatchScreen) {
      final result = await context.pushNamed(
        AccountingRouteName.chartOfAccountsForm,
        pathParameters: GoRouterState.of(context).pathParameters,
        extra: config,
      );
      if (result is ChartOfAccount && context.mounted) {
        context.read<ChartOfAccountsBloc>().add(
          ChartAccountSavedEvent(account: result),
        );
      } else if (result == true && context.mounted) {
        context.read<ChartOfAccountsBloc>().add(
          const InitChartOfAccountsEvent(),
        );
      }
      return;
    }
    context.read<ChartOfAccountsBloc>().add(
      OpenChartOfAccountFormDrawerEvent(config: config),
    );
  }

  Future<void> _presentSearch(BuildContext context) async {
    if (context.isMobileScreen || context.isWatchScreen) {
      context.pushNamed(
        AccountingRouteName.chartOfAccountsSearch,
        pathParameters: GoRouterState.of(context).pathParameters,
      );
      return;
    }
    context.read<ChartOfAccountsBloc>().add(
      const OpenChartOfAccountsSearchDrawerEvent(),
    );
  }

  double _drawerWidth(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double proportionalWidth = screenWidth * 0.34;
    return proportionalWidth.clamp(380.0, 460.0);
  }
}
