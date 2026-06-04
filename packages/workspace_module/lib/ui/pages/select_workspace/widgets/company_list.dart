import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/select_workspace/bloc/select_workspace_bloc.dart';
import 'package:workspace_module/ui/pages/select_workspace/bloc/select_workspace_state.dart';
import 'package:workspace_module/ui/pages/select_workspace/widgets/company_card.dart';

/// Displays the list of company cards using [SelectWorkspaceBloc].
///
/// Shows a loading indicator while fetching, an error state on failure,
/// or the list of [CompanyCard] widgets.
class CompanyList extends StatelessWidget {
  const CompanyList({super.key});

  @override
  Widget build(BuildContext context) {
    const double spacing = 8.0;
    double maxExtent = 340;
    const double cardHeight = 160.0;
    if (context.isMobileScreen || context.isWatchScreen) {
      maxExtent = double.infinity;
    }
    return BlocBuilder<SelectWorkspaceBloc, SelectWorkspaceState>(
      builder: (context, state) {
        return SliverGrid.builder(
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: maxExtent,
            mainAxisExtent: cardHeight,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
          ),
          itemBuilder: (context, index) {
            final Company company = state.companies[index];
            return CompanyCard(company: company);
          },
          itemCount: state.companies.length,
        );
      },
    );
  }
}
