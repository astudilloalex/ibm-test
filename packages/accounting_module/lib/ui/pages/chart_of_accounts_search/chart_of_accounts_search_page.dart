import 'package:accounting_module/src/application/chart_of_accounts_service.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_state.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/widgets/search_filters_section.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/widgets/search_results_section.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class ChartOfAccountsSearchPage extends StatelessWidget {
  const ChartOfAccountsSearchPage({
    super.key,
    this.isDrawer = false,
    this.onCloseRequested,
  });

  final bool isDrawer;
  final VoidCallback? onCloseRequested;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChartOfAccountsSearchBloc(
        chartOfAccountsService: GetIt.I<ChartOfAccountsService>(),
      ),
      child:
          BlocListener<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
            listenWhen: (previous, current) =>
                previous.failure != current.failure,
            listener: (context, state) {
              final failure = state.failure;
              if (failure != null) {
                AppTopSnackBar.error(
                  context,
                  message: failure.localizedMessage(
                    AppLocalizations.of(context)!,
                  ),
                );
              }
            },
            child: Scaffold(
              backgroundColor: isDrawer ? Colors.transparent : null,
              appBar: _buildAppBar(context),
              body: const SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SearchFiltersSection(),
                      SizedBox(height: 16),
                      Expanded(child: SearchResultsSection()),
                    ],
                  ),
                ),
              ),
            ),
          ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      title: Text(l10n.advancedSearch),
      leading: isDrawer
          ? IconButton(
              icon: const Icon(AccrueIcons.close),
              onPressed: onCloseRequested ?? () => Navigator.of(context).pop(),
            )
          : null,
      actions: [
        BlocBuilder<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
          builder: (context, state) {
            return TextButton(
              onPressed: () {
                context.read<ChartOfAccountsSearchBloc>().add(
                  const ClearFiltersEvent(),
                );
              },
              child: Text(l10n.clear),
            );
          },
        ),
      ],
    );
  }
}
