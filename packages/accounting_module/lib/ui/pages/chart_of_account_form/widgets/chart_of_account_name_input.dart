import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_bloc.dart';
import 'package:accrue_core/i18n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountNameInput extends StatelessWidget {
  const ChartOfAccountNameInput({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final ChartOfAccountFormBloc bloc = context.read<ChartOfAccountFormBloc>();
    return TextFormField(
      controller: bloc.accountNameController,
      decoration: InputDecoration(
        labelText: l10n.accountName,
        hintText: l10n.accountNameHint,
      ),
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.next,
      validator: (value) {
        if (value == null || value.isEmpty) return l10n.accountNameRequired;
        return null;
      },
    );
  }
}
