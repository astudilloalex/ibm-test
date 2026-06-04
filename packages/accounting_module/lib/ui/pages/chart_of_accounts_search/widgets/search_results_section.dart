import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_config.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_state.dart';
import 'package:accounting_module/ui/routes/accounting_route_name.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SearchResultsSection extends StatelessWidget {
  const SearchResultsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      builder: (context, state) {
        final l10n = AppLocalizations.of(context)!;
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!state.hasSearched) {
          return Center(child: Text(l10n.enterFiltersAndPressSearch));
        }

        if (state.results.isEmpty) {
          return Center(child: Text(l10n.noAccountsFound));
        }

        return ListView.separated(
          itemCount: state.results.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final account = state.results[index];
            return ListTile(
              leading: const Icon(Icons.folder),
              title: Text(account.name),
              subtitle: Text(account.customCode),
              onTap: () {
                final config = ChartOfAccountFormConfig.edit(account);
                if (context.isMobileScreen || context.isWatchScreen) {
                  context.replaceNamed(
                    AccountingRouteName.chartOfAccountsForm,
                    pathParameters: GoRouterState.of(context).pathParameters,
                    extra: config,
                  );
                } else {
                  Navigator.of(context).pop(); // Close search drawer
                  context.read<ChartOfAccountsBloc>().add(
                    OpenChartOfAccountFormDrawerEvent(config: config),
                  );
                }
              },
              trailing: Chip(
                backgroundColor: account.active
                    ? Colors.green.withValues(alpha: 0.1)
                    : Colors.grey.withValues(alpha: 0.1),
                labelStyle: TextStyle(
                  color: account.active ? Colors.green : Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                label: Text(
                  account.active
                      ? l10n.active.toUpperCase()
                      : l10n.inactive.toUpperCase(),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
