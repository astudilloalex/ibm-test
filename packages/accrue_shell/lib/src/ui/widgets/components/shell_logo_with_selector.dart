import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ShellLogoWithSelector extends StatelessWidget {
  const ShellLogoWithSelector({
    super.key,
    required this.activeCompany,
    required this.companies,
    required this.logoWidget,
    required this.onCompanyChanged,
    required this.onAddCompanyTap,
    required this.showAddCompanyOption,
  });

  final Company? activeCompany;
  final List<Company> companies;
  final Widget? logoWidget;
  final ValueChanged<CompanySelectorItem>? onCompanyChanged;
  final VoidCallback? onAddCompanyTap;
  final bool showAddCompanyOption;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (logoWidget != null) ...[
          logoWidget!,
          const SizedBox(width: AccrueSpacing.lg),
        ],
        if (companies.isNotEmpty)
          CompanySelector(
            selectedCompany: _mapCompanyToSelectorItem(activeCompany),
            companies: companies.map(_mapCompanyToSelectorItem).toList(),
            onCompanyChanged: onCompanyChanged,
            showAddCompanyOption: showAddCompanyOption,
            onAddCompanyTap: onAddCompanyTap,
          ),
      ],
    );
  }

  CompanySelectorItem _mapCompanyToSelectorItem(Company? company) {
    if (company == null) {
      return const CompanySelectorItem(id: '', name: 'Sin empresa');
    }
    return CompanySelectorItem(
      id: company.id.toString(),
      name: company.tradename,
      isOwner: company.createdByUser?.id == company.user?.id,
    );
  }
}
