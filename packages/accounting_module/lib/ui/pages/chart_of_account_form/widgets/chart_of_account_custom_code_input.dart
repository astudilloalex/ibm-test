import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_bloc.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountCustomCodeInput extends StatelessWidget {
  const ChartOfAccountCustomCodeInput({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final ChartOfAccountFormBloc bloc = context.read<ChartOfAccountFormBloc>();
    return TextFormField(
      controller: bloc.customCodeController,
      decoration: InputDecoration(
        labelText: l10n.customCode,
        hintText: l10n.customCodeHint,
      ),
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.next,
      validator: (value) {
        if (value == null || value.isEmpty) return l10n.customCodeRequired;
        return null;
      },
    );
  }
}
