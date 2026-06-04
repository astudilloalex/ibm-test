import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_state.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountsSearchSubmitButton extends StatelessWidget {
  const ChartOfAccountsSearchSubmitButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bloc = context.read<ChartOfAccountsSearchBloc>();

    return BlocBuilder<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      buildWhen: (previous, current) =>
          previous.canSearch != current.canSearch ||
          previous.isLoading != current.isLoading,
      builder: (context, state) {
        return FilledButton.icon(
          onPressed: state.canSearch && !state.isLoading
              ? () => bloc.add(const SubmitSearchEvent())
              : null,
          icon: state.isLoading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(AccrueIcons.search),
          label: Text(l10n.search),
        );
      },
    );
  }
}
