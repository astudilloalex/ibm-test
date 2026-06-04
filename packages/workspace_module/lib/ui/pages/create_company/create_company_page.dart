import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_state.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/create_company_actions.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/create_company_form.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/create_company_header.dart';
import 'package:workspace_module/ui/routes/workspace_route_name.dart';

/// Page for creating a new company.
///
/// Uses [CreateCompanyBloc] for form state management.
/// All widgets are separated and access the Bloc via context.
class CreateCompanyPage extends StatelessWidget {
  const CreateCompanyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocListener<CreateCompanyBloc, CreateCompanyState>(
        listener: (context, state) {
          if (state.isSuccess) {
            context.goNamed(WorkspaceRouteName.gate);
          }
        },
        child: ListView(
          padding: context.pageHorizontalPadding.copyWith(
            top: AccrueSpacing.lg,
            bottom: AccrueSpacing.xxl,
          ),
          children: [
            CreateCompanyHeader(
              onBack: () {
                context.goNamed(WorkspaceRouteName.gate);
              },
            ),
            const SizedBox(height: AccrueSpacing.xxl),
            const CreateCompanyForm(),
            const SizedBox(height: AccrueSpacing.xxl),
            const CreateCompanyActions(),
            const SizedBox(height: AccrueSpacing.xxl),
          ],
        ),
      ),
    );
  }
}
