import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_event.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_state.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountTypeDropdownButton extends StatelessWidget {
  const ChartOfAccountTypeDropdownButton({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return BlocBuilder<ChartOfAccountFormBloc, ChartOfAccountFormState>(
      buildWhen: (previous, current) {
        return previous.selectedAccountType != current.selectedAccountType ||
            previous.isAccountTypeLocked != current.isAccountTypeLocked;
      },
      builder: (context, state) {
        return DropdownButtonFormField<AccountType>(
          key: ValueKey(state.selectedAccountType),
          decoration: InputDecoration(
            labelText: l10n.accountType,
            hintText: l10n.selectAccountType,
          ),
          isExpanded: true,
          initialValue: state.selectedAccountType,
          items: AccountType.values.map((accountType) {
            return DropdownMenuItem<AccountType>(
              value: accountType,
              child: Text(accountType.label(l10n)),
            );
          }).toList(),
          onChanged: state.isAccountTypeLocked
              ? null
              : (value) {
                  if (value == null) return;
                  context.read<ChartOfAccountFormBloc>().add(
                    AccountTypeChangedEvent(value),
                  );
                },
          validator: (value) {
            return value == null ? l10n.accountTypeRequired : null;
          },
        );
      },
    );
  }
}
