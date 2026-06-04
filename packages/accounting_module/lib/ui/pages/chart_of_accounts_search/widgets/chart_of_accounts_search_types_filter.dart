import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_state.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountsSearchTypesFilter extends StatelessWidget {
  const ChartOfAccountsSearchTypesFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bloc = context.read<ChartOfAccountsSearchBloc>();

    return BlocBuilder<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      buildWhen: (previous, current) =>
          previous.accountTypes != current.accountTypes,
      builder: (context, state) {
        return Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l10n.typesLabel),
            ...AccountType.values.map((type) {
              final isSelected = state.accountTypes.contains(type);
              return FilterChip(
                label: Text(type.label(l10n)),
                selected: isSelected,
                onSelected: (selected) {
                  final newTypes = List<AccountType>.from(bloc.state.accountTypes);
                  if (selected) {
                    newTypes.add(type);
                  } else {
                    newTypes.remove(type);
                  }
                  bloc.add(
                    SearchQueryChangedEvent(
                      searchTerm: bloc.state.searchTerm,
                      active: bloc.state.active,
                      accountTypes: newTypes,
                      levels: bloc.state.levels,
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
