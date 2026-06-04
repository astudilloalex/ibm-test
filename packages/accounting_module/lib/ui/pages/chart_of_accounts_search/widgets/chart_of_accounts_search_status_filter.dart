import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_state.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountsSearchStatusFilter extends StatelessWidget {
  const ChartOfAccountsSearchStatusFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bloc = context.read<ChartOfAccountsSearchBloc>();

    return BlocBuilder<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      buildWhen: (previous, current) => previous.active != current.active,
      builder: (context, state) {
        return Row(
          children: [
            Text(l10n.statusLabel),
            const SizedBox(width: 8),
            SegmentedButton<bool?>(
              segments: [
                ButtonSegment(value: null, label: Text(l10n.all)),
                ButtonSegment(value: true, label: Text(l10n.active)),
                ButtonSegment(value: false, label: Text(l10n.inactive)),
              ],
              selected: {state.active},
              onSelectionChanged: (Set<bool?> newSelection) {
                bloc.add(
                  SearchQueryChangedEvent(
                    searchTerm: bloc.state.searchTerm,
                    active: newSelection.first,
                    accountTypes: bloc.state.accountTypes,
                    levels: bloc.state.levels,
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
