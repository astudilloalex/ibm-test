import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_state.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountsSearchLevelsFilter extends StatelessWidget {
  const ChartOfAccountsSearchLevelsFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bloc = context.read<ChartOfAccountsSearchBloc>();

    return BlocBuilder<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      buildWhen: (previous, current) => previous.levels != current.levels,
      builder: (context, state) {
        return Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l10n.levelLabel),
            ...[1, 2, 3, 4, 5].map((level) {
              final isSelected = state.levels.contains(level);
              return FilterChip(
                label: Text(level.toString()),
                selected: isSelected,
                onSelected: (selected) {
                  final newLevels = List<int>.from(bloc.state.levels);
                  if (selected) {
                    newLevels.add(level);
                  } else {
                    newLevels.remove(level);
                  }
                  bloc.add(
                    SearchQueryChangedEvent(
                      searchTerm: bloc.state.searchTerm,
                      active: bloc.state.active,
                      accountTypes: bloc.state.accountTypes,
                      levels: newLevels,
                    ),
                  );
                },
              );
            }),
          ],
        );
      },
    );
  }
}
