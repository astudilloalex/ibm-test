import 'package:accounting_module/ui/pages/chart_of_accounts/models/chart_of_accounts_table_columns.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ChartOfAccountsTableHeader extends StatelessWidget {
  const ChartOfAccountsTableHeader({super.key, required this.columns});

  final ChartOfAccountsTableColumns columns;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: columns.codeFlex,
          child: Text(
            AppLocalizations.of(context)!.code.toUpperCase(),
            style: _headerTextStyle,
          ),
        ),
        Expanded(
          flex: columns.nameFlex,
          child: Text(
            AppLocalizations.of(context)!.accountName.toUpperCase(),
            style: _headerTextStyle,
          ),
        ),
        Expanded(
          flex: columns.typeFlex,
          child: Text(
            AppLocalizations.of(context)!.type.toUpperCase(),
            style: _headerTextStyle,
          ),
        ),
        Expanded(
          flex: columns.levelFlex,
          child: Text(
            AppLocalizations.of(context)!.level.toUpperCase(),
            style: _headerTextStyle,
          ),
        ),
        Expanded(
          flex: columns.statusFlex,
          child: Text(
            AppLocalizations.of(context)!.status.toUpperCase(),
            style: _headerTextStyle,
          ),
        ),
        Expanded(
          flex: columns.actionsFlex,
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              AppLocalizations.of(context)!.actions.toUpperCase(),
              style: _headerTextStyle,
            ),
          ),
        ),
      ],
    );
  }

  TextStyle get _headerTextStyle {
    return AccrueTypography.labelMedium.copyWith(
      color: AccrueColors.textSecondary,
      fontWeight: AccrueTypography.semiBold,
    );
  }
}
