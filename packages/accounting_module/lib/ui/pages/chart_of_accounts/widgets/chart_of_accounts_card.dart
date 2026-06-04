import 'package:accounting_module/ui/pages/chart_of_accounts/models/chart_of_account_visible_item.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/models/chart_of_accounts_table_columns.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_accounts_card_mobile.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_accounts_card_tablet.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ChartOfAccountsCard extends StatelessWidget {
  const ChartOfAccountsCard({
    super.key,
    required this.chartOfAccount,
    required this.columns,
    required this.onEditAccountTap,
    required this.onAddSubaccountTap,
  });

  final ChartOfAccountVisibleItem chartOfAccount;
  final ChartOfAccountsTableColumns columns;
  final ValueChanged<ChartOfAccount> onEditAccountTap;
  final ValueChanged<ChartOfAccount> onAddSubaccountTap;

  @override
  Widget build(BuildContext context) {
    return AccrueResponsiveBuilder(
      mobile: (context) => ChartOfAccountsCardMobile(
        chartOfAccount: chartOfAccount,
        onEditAccountTap: onEditAccountTap,
        onAddSubaccountTap: onAddSubaccountTap,
      ),
      tablet: (context) => ChartOfAccountsCardTablet(
        chartOfAccount: chartOfAccount,
        columns: columns,
        onEditAccountTap: onEditAccountTap,
        onAddSubaccountTap: onAddSubaccountTap,
      ),
    );
  }
}
