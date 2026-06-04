import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_state.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_form_body.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_form_footer.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_form_header.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_form_texts.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountFormSurface extends StatelessWidget {
  const ChartOfAccountFormSurface({
    super.key,
    required this.isDrawer,
    required this.onCloseRequested,
  });

  final bool isDrawer;
  final VoidCallback onCloseRequested;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Material(
      color: AccrueColors.surface,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          children: [
            BlocBuilder<ChartOfAccountFormBloc, ChartOfAccountFormState>(
              builder: (context, state) => ChartOfAccountFormHeader(
                title: chartOfAccountFormTitle(l10n, state.mode),
                subtitle: chartOfAccountFormSubtitle(l10n, state.mode),
                onCloseRequested: onCloseRequested,
              ),
            ),
            const Divider(height: 1.0, color: AccrueColors.border),
            Expanded(child: ChartOfAccountFormBody(isDrawer: isDrawer)),
            const Divider(height: 1.0, color: AccrueColors.border),
            ChartOfAccountFormFooter(onCloseRequested: onCloseRequested),
          ],
        ),
      ),
    );
  }
}
