import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_event.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_state.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountParentInput extends StatelessWidget {
  const ChartOfAccountParentInput({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final ChartOfAccountFormBloc bloc = context.read<ChartOfAccountFormBloc>();
    return BlocBuilder<ChartOfAccountFormBloc, ChartOfAccountFormState>(
      buildWhen: (previous, current) {
        return previous.isParentLocked != current.isParentLocked ||
            previous.filteredParentAccounts != current.filteredParentAccounts;
      },
      builder: (context, state) {
        final List<ChartOfAccount> accounts = state.filteredParentAccounts;
        return TextFormField(
          controller: bloc.parentAccountController,
          readOnly: state.isParentLocked,
          decoration: InputDecoration(
            labelText: l10n.parentAccount,
            hintText: l10n.parentAccountHint,
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    bloc.add(const SearchParentAccountsEvent());
                  },
                  icon: const Icon(Icons.search_outlined),
                ),
                if (accounts.isNotEmpty)
                  IconButton(
                    onPressed: () {
                      bloc.add(const ClearParentAccountQueryEvent());
                    },
                    icon: const Icon(Icons.clear_outlined),
                  ),
              ],
            ),
          ),
          onFieldSubmitted: (_) {
            bloc.add(const SearchParentAccountsEvent());
          },
        );
      },
    );
  }
}
