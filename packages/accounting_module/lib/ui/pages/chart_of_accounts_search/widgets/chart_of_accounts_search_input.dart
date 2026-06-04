import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_state.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountsSearchInput extends StatelessWidget {
  const ChartOfAccountsSearchInput({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bloc = context.read<ChartOfAccountsSearchBloc>();

    return BlocBuilder<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      buildWhen: (previous, current) =>
          previous.searchTerm != current.searchTerm,
      builder: (context, state) {
        return TextFormField(
          controller: bloc.searchController,
          decoration: InputDecoration(
            hintText: l10n.searchByCodeOrName,
            prefixIcon: const Icon(AccrueIcons.search),
          ),
          onChanged: (value) {
            bloc.add(
              SearchQueryChangedEvent(
                searchTerm: value,
                active: bloc.state.active,
                accountTypes: bloc.state.accountTypes,
                levels: bloc.state.levels,
              ),
            );
          },
        );
      },
    );
  }
}
