import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_event.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_state.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_mode.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_custom_code_input.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_form_centered_divider.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_form_import_card.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_form_parent_suggestions.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_name_input.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_parent_input.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_type_dropdown_button.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountFormBody extends StatelessWidget {
  const ChartOfAccountFormBody({super.key, required this.isDrawer});

  final bool isDrawer;

  @override
  Widget build(BuildContext context) {
    final ChartOfAccountFormBloc bloc = context.read<ChartOfAccountFormBloc>();
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Form(
      key: bloc.formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: BlocBuilder<ChartOfAccountFormBloc, ChartOfAccountFormState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(AccrueSpacing.lg),
            children: [
              const ChartOfAccountCustomCodeInput(),
              const SizedBox(height: AccrueSpacing.lg),
              const ChartOfAccountNameInput(),
              const SizedBox(height: AccrueSpacing.lg),
              const ChartOfAccountTypeDropdownButton(),
              const SizedBox(height: AccrueSpacing.lg),
              const ChartOfAccountParentInput(),
              if (state.isLoadingParentAccounts) ...[
                const SizedBox(height: AccrueSpacing.lg),
                const LinearProgressIndicator(minHeight: 2.0),
              ],
              if (state.showParentSuggestions) ...[
                const SizedBox(height: AccrueSpacing.lg),
                ChartOfAccountParentSuggestions(
                  accounts: state.filteredParentAccounts,
                  onSelected: (account) {
                    bloc.add(ParentAccountSelectedEvent(account));
                  },
                ),
              ],
              if (state.mode == ChartOfAccountFormMode.create) ...[
                const SizedBox(height: AccrueSpacing.lg),
                ChartOfAccountFormCenteredDivider(label: l10n.otherOptions),
                const SizedBox(height: AccrueSpacing.lg),
                ChartOfAccountFormImportCard(
                  title: l10n.importChartOfAccountsFromExcel,
                  description: l10n.uploadAccountCatalogFromExcelDescription,
                  buttonLabel: l10n.selectFile,
                  onTap: () {
                    bloc.add(const ImportChartOfAccountsFromExcelEvent());
                  },
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
