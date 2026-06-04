import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_event.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_state.dart';
import 'package:workspace_module/ui/routes/workspace_route_name.dart';

/// Action buttons for the Create Company form.
///
/// Contains Cancel and Create Company buttons.
/// Reads submitting state from [CreateCompanyBloc].
class CreateCompanyActions extends StatelessWidget {
  const CreateCompanyActions({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return BlocBuilder<CreateCompanyBloc, CreateCompanyState>(
      buildWhen: (previous, current) =>
          previous.isSubmitting != current.isSubmitting,
      builder: (context, state) {
        return Row(
          children: [
            OutlinedButton(
              onPressed: state.isSubmitting
                  ? null
                  : () {
                      context.goNamed(WorkspaceRouteName.gate);
                    },
              child: Text(l10n.cancel),
            ),
            const SizedBox(width: AccrueSpacing.md),
            FilledButton.icon(
              onPressed: state.isSubmitting
                  ? null
                  : () {
                      context.read<CreateCompanyBloc>().add(
                        const SubmitCreateCompanyEvent(),
                      );
                    },
              icon: state.isSubmitting
                  ? const SizedBox(
                      width: 18.0,
                      height: 18.0,
                      child: CircularProgressIndicator.adaptive(
                        strokeWidth: 2.0,
                      ),
                    )
                  : Icon(Icons.adaptive.arrow_forward_outlined),
              label: Text(l10n.createCompany),
            ),
          ],
        );
      },
    );
  }
}
