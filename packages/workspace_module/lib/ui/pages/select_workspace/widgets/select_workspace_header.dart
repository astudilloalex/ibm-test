import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:workspace_module/ui/pages/select_workspace/widgets/new_company_button.dart';

/// Header widget displaying "Mis Empresas" title.
class SelectWorkspaceHeader extends StatelessWidget {
  const SelectWorkspaceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Wrap(
      spacing: 16.0,
      runSpacing: 16.0,
      alignment: WrapAlignment.spaceBetween,
      children: [
        Text(l10n.myCompanies, style: AccrueTypography.titleLarge),
        const NewCompanyButton(),
      ],
    );
  }
}
