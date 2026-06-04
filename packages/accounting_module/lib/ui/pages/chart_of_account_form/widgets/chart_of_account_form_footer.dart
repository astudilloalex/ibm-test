import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_event.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_state.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountFormFooter extends StatelessWidget {
  const ChartOfAccountFormFooter({super.key, required this.onCloseRequested});

  final VoidCallback onCloseRequested;

  @override
  Widget build(BuildContext context) {
    final ChartOfAccountFormBloc bloc = context.read<ChartOfAccountFormBloc>();
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(AccrueSpacing.xxl),
      child: BlocBuilder<ChartOfAccountFormBloc, ChartOfAccountFormState>(
        builder: (context, state) {
          final String submitLabel = state.isEditMode
              ? l10n.saveAccount
              : l10n.createAccount;
          return Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: state.isSubmitting ? null : onCloseRequested,
                  child: Text(l10n.cancel),
                ),
              ),
              const SizedBox(width: AccrueSpacing.md),
              Expanded(
                child: FilledButton(
                  onPressed: state.isSubmitting
                      ? null
                      : () => bloc.add(const SubmitChartOfAccountFormEvent()),
                  child: state.isSubmitting
                      ? const SizedBox(
                          width: 18.0,
                          height: 18.0,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.0,
                            color: AccrueColors.white,
                          ),
                        )
                      : Text(submitLabel),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
