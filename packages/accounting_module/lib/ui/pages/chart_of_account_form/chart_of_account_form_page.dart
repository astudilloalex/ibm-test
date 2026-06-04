import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/bloc/chart_of_account_form_state.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_form_surface.dart';
import 'package:accounting_module/ui/pages/chart_of_account_form/widgets/chart_of_account_import_errors_dialog.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ChartOfAccountFormPage extends StatelessWidget {
  const ChartOfAccountFormPage({
    super.key,
    this.isDrawer = false,
    this.onCloseRequested,
    this.onSaved,
    this.onImported,
  });

  final bool isDrawer;
  final VoidCallback? onCloseRequested;
  final ValueChanged<ChartOfAccount>? onSaved;
  final VoidCallback? onImported;

  @override
  Widget build(BuildContext context) {
    final Widget content = MultiBlocListener(
      listeners: [
        BlocListener<ChartOfAccountFormBloc, ChartOfAccountFormState>(
          listenWhen: (previous, current) =>
              previous.failure != current.failure && current.failure != null,
          listener: (context, state) {
            final failure = state.failure;
            if (failure == null) return;

            if (failure is BulkImportFailure) {
              AppTopSnackBar.error(
                context,
                message: AppLocalizations.of(context)!.importedXAccountsYErrorsFound(
                  failure.valid,
                  failure.invalid,
                ),
              );
              showImportErrorsDialogOrSheet(context, failure);
              return;
            }

            AppTopSnackBar.error(
              context,
              message: failure.localizedMessage(AppLocalizations.of(context)!),
            );
          },
        ),
        BlocListener<ChartOfAccountFormBloc, ChartOfAccountFormState>(
          listenWhen: (previous, current) =>
              previous.submitFeedbackCount != current.submitFeedbackCount,
          listener: (context, state) {
            final ChartOfAccount? savedAccount = state.savedAccount;
            if (savedAccount != null) {
              onSaved?.call(savedAccount);
            }
            context.pop(savedAccount);
          },
        ),
        BlocListener<ChartOfAccountFormBloc, ChartOfAccountFormState>(
          listenWhen: (previous, current) =>
              previous.importFeedbackCount != current.importFeedbackCount,
          listener: (context, state) {
            onImported?.call();
            context.pop(true);
          },
        ),
      ],
      child: ChartOfAccountFormSurface(
        isDrawer: isDrawer,
        onCloseRequested:
            onCloseRequested ?? () => Navigator.of(context).maybePop(),
      ),
    );
    if (isDrawer) return content;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(child: content),
    );
  }
}
