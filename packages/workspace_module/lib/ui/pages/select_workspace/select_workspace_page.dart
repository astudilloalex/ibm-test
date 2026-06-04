import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:workspace_module/ui/pages/select_workspace/widgets/company_list.dart';
import 'package:workspace_module/ui/pages/select_workspace/widgets/select_workspace_header.dart';

/// Page displaying the user's companies ("Mis Empresas").
///
/// Uses [SelectWorkspaceBloc] for state management (provided via route).
/// All sub-widgets are separated and access the Bloc via context.
class SelectWorkspacePage extends StatelessWidget {
  const SelectWorkspacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: AccrueSpacing.lg)),
        SliverPadding(
          padding: context.pageHorizontalPadding,
          sliver: const SliverToBoxAdapter(child: SelectWorkspaceHeader()),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AccrueSpacing.lg)),
        SliverPadding(
          padding: context.pageHorizontalPadding,
          sliver: const CompanyList(),
        ),
      ],
    );
  }
}
