import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_shell/accrue_shell.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/select_workspace/widgets/company_card_header.dart';
import 'package:workspace_module/ui/pages/select_workspace/widgets/company_card_info.dart';

/// A card displaying a single company with header, info, and action buttons.
///
/// Composes [CompanyCardHeader], [CompanyCardInfo], and [CompanyCardActions].
class CompanyCard extends StatelessWidget {
  const CompanyCard({super.key, required this.company});

  final Company company;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      shadowColor: AccrueColors.shadowLight,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          context.read<ShellBloc>().add(
            ChangeActiveCompanyEvent(company: company),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CompanyCardHeader(
              tradename: company.tradename,
              isActive: company.active,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AccrueSpacing.sm),
                children: [
                  CompanyCardInfo(
                    tradename: company.tradename,
                    socialReason: company.person?.socialReason,
                    idCard: company.person?.idCard ?? '',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
