import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ChartOfAccountsPageHeader extends StatelessWidget {
  const ChartOfAccountsPageHeader({
    super.key,
    required this.onNewAccountTap,
    required this.onImportExcelTap,
    required this.onSearchTap,
  });

  final VoidCallback onNewAccountTap;
  final VoidCallback onImportExcelTap;
  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    return AccrueResponsiveBuilder(
      mobile: (context) {
        return Column(
          spacing: 16.0,
          children: [
            const _HeaderCopy(),
            _HeaderActions(
              onNewAccountTap: onNewAccountTap,
              onImportExcelTap: onImportExcelTap,
              onSearchTap: onSearchTap,
            ),
          ],
        );
      },
      tablet: (context) {
        return Row(
          spacing: 16.0,
          children: [
            const Expanded(child: _HeaderCopy()),
            _HeaderActions(
              onNewAccountTap: onNewAccountTap,
              onImportExcelTap: onImportExcelTap,
              onSearchTap: onSearchTap,
            ),
          ],
        );
      },
    );
  }
}

class _HeaderCopy extends StatelessWidget {
  const _HeaderCopy();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Column(
      spacing: 8.0,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.chartOfAccounts,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: AccrueTypography.headlineSmall.fontSize,
          ),
        ),
        Text(
          l10n.manageOrganizationAccountingStructure,
          style: TextStyle(fontSize: AccrueTypography.bodyMedium.fontSize),
        ),
      ],
    );
  }
}

class _HeaderActions extends StatelessWidget {
  const _HeaderActions({
    required this.onNewAccountTap,
    required this.onImportExcelTap,
    required this.onSearchTap,
  });

  final VoidCallback onNewAccountTap;
  final VoidCallback onImportExcelTap;
  final VoidCallback onSearchTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Wrap(
      spacing: 12.0,
      runSpacing: 12.0,
      alignment: WrapAlignment.end,
      children: [
        OutlinedButton.icon(
          onPressed: onSearchTap,
          label: Text(l10n.search),
          icon: const Icon(AccrueIcons.search),
        ),
        FilledButton.icon(
          onPressed: onNewAccountTap,
          label: Text(l10n.newAccount),
          icon: const Icon(AccrueIcons.add),
        ),
      ],
    );
  }
}
