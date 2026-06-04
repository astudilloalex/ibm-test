import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_state.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/models/chart_of_account_visible_item.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/models/chart_of_accounts_table_columns.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_account_actions.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_account_name_tile.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_account_type_badge.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/toggle_active_account_dialog.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountsCardTablet extends StatelessWidget {
  const ChartOfAccountsCardTablet({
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
    final ChartOfAccount account = chartOfAccount.chartOfAccount;
    final double indent = chartOfAccount.depth * columns.indentSize;
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return SizedBox(
      height: columns.rowHeight,
      child: Container(
        decoration: BoxDecoration(
          color: chartOfAccount.isExpanded
              ? Theme.of(
                  context,
                ).extension<AppColorExtension>()!.tableHeaderBackground
              : null,
          border: const Border(
            bottom: BorderSide(color: AccrueColors.slate200),
            left: BorderSide(color: AccrueColors.slate200),
            right: BorderSide(color: AccrueColors.slate200),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: columns.horizontalPadding),
          child: Row(
            spacing: 8.0,
            children: [
              Expanded(
                flex: columns.codeFlex,
                child: Row(
                  children: [
                    SizedBox(width: indent),
                    Flexible(
                      child: Text(
                        account.customCode,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: chartOfAccount.isExpanded
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: !account.active
                              ? Theme.of(context).disabledColor
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: columns.nameFlex,
                child: ChartOfAccountNameTile(
                  chartOfAccount: chartOfAccount,
                  indent: indent,
                ),
              ),
              Expanded(
                flex: columns.typeFlex,
                child: ChartOfAccountTypeBadge(
                  accountType: account.accountType,
                  isMobile: false,
                ),
              ),
              Expanded(
                flex: columns.levelFlex,
                child: Text(
                  l10n.levelX(account.level),
                  style: TextStyle(
                    color: !account.active
                        ? Theme.of(context).disabledColor
                        : null,
                  ),
                ),
              ),
              Expanded(
                flex: columns.statusFlex,
                child: BlocBuilder<ChartOfAccountsBloc, ChartOfAccountsState>(
                  buildWhen: (previous, current) =>
                      previous.togglingActiveCodes !=
                      current.togglingActiveCodes,
                  builder: (context, state) {
                    final bool isToggling = state.isTogglingActive(
                      account.code,
                    );
                    return Align(
                      alignment: Alignment.centerLeft,
                      child: isToggling
                          ? const SizedBox(
                              width: 20.0,
                              height: 20.0,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Switch.adaptive(
                              value: account.active,
                              onChanged: (_) =>
                                  _onToggleActive(context, account),
                            ),
                    );
                  },
                ),
              ),
              Expanded(
                flex: columns.actionsFlex,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: ChartOfAccountActions(
                    chartOfAccount: account,
                    onEdit: () => onEditAccountTap(account),
                    onAddSubaccount: () => onAddSubaccountTap(account),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onToggleActive(
    BuildContext context,
    ChartOfAccount account,
  ) async {
    final bool? includeChildren = await ToggleActiveAccountDialog.show(
      context,
      isCurrentlyActive: account.active,
      hasChildren: account.hasChildren,
    );
    if (includeChildren == null || !context.mounted) return;
    context.read<ChartOfAccountsBloc>().add(
      ToggleActiveChartAccountEvent(
        accountCode: account.code,
        includeChildren: includeChildren,
      ),
    );
  }
}
