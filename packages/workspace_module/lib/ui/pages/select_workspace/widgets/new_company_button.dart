import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:workspace_module/ui/pages/select_workspace/bloc/select_workspace_bloc.dart';
import 'package:workspace_module/ui/pages/select_workspace/bloc/select_workspace_state.dart';
import 'package:workspace_module/ui/routes/workspace_route_name.dart';

/// Full-width blue button "+ Nueva Empresa".
///
/// Navigates to the create company page.
class NewCompanyButton extends StatelessWidget {
  const NewCompanyButton({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return BlocSelector<SelectWorkspaceBloc, SelectWorkspaceState, bool>(
      selector: (state) => state.canCreateCompany,
      builder: (context, canCreateCompany) {
        return !canCreateCompany
            ? const SizedBox.shrink()
            : FilledButton.icon(
                onPressed: () {
                  context.goNamed(WorkspaceRouteName.createCompany);
                },
                icon: const Icon(Icons.add),
                label: Text(l10n.newCompanyButton),
              );
      },
    );
  }
}
