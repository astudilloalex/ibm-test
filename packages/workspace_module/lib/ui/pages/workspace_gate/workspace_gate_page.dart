import 'package:accrue_shell/accrue_shell.dart';
import 'package:auth_module/auth_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:workspace_module/ui/pages/empty_workspace/empty_workspace_page.dart';
import 'package:workspace_module/ui/pages/select_workspace/bloc/select_workspace_bloc.dart';
import 'package:workspace_module/ui/pages/select_workspace/select_workspace_page.dart';
import 'package:workspace_module/ui/pages/workspace_gate/bloc/workspace_gate_bloc.dart';
import 'package:workspace_module/ui/pages/workspace_gate/bloc/workspace_gate_state.dart';

/// Routes the user to the appropriate workspace page based on their
/// workspace membership status.
class WorkspaceGatePage extends StatelessWidget {
  const WorkspaceGatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<WorkspaceGateBloc, WorkspaceGateState>(
      listener: (context, state) {
        if (state.isLoading && !context.loaderOverlay.visible) {
          context.loaderOverlay.show();
          return;
        }

        if (!state.isLoading && context.loaderOverlay.visible) {
          context.loaderOverlay.hide();
        }

        // Initialize ShellBloc with user and companies when data is ready
        if (!state.isLoading && state.failure == null) {
          final user = GetIt.I<AuthSessionProvider>().currentUser;
          context.read<ShellBloc>().add(
            InitShellEvent(companies: state.companies, user: user),
          );
        }
      },
      child: BlocBuilder<WorkspaceGateBloc, WorkspaceGateState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center();
          }

          if (state.companies.isEmpty) {
            return EmptyWorkspacePage(
              suscriptionAvailable: state.currentSubscription != null,
            );
          }

          return BlocProvider(
            create: (_) => SelectWorkspaceBloc(
              companies: state.companies,
              authSessionProvider: GetIt.I<AuthSessionProvider>(),
            ),
            child: const SelectWorkspacePage(),
          );
        },
      ),
    );
  }
}
