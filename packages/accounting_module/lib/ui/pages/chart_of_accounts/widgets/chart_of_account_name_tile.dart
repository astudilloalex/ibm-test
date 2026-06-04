import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/models/chart_of_account_visible_item.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountNameTile extends StatelessWidget {
  const ChartOfAccountNameTile({
    super.key,
    required this.chartOfAccount,
    required this.indent,
  });

  final ChartOfAccountVisibleItem chartOfAccount;
  final double indent;

  @override
  Widget build(BuildContext context) {
    final ChartOfAccount account = chartOfAccount.chartOfAccount;
    return Row(
      children: [
        SizedBox(width: indent),
        Flexible(
          child: ListTile(
            minLeadingWidth: 0.0,
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Tooltip(
              message: account.name,
              child: Text(
                account.name,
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
            leading: chartOfAccount.isLoadingChildren
                ? const SizedBox(
                    width: 18.0,
                    height: 18.0,
                    child: CircularProgressIndicator.adaptive(),
                  )
                : account.hasChildren
                ? Icon(
                    chartOfAccount.isExpanded
                        ? Icons.arrow_drop_down
                        : Icons.arrow_right,
                    color: !account.active
                        ? Theme.of(context).disabledColor
                        : null,
                  )
                : Icon(
                    Icons.subdirectory_arrow_right_outlined,
                    color: Theme.of(context).disabledColor,
                    size: 18.0,
                  ),
            onTap:
                account.hasChildren &&
                    !chartOfAccount.isLoadingChildren &&
                    account.active
                ? () {
                    context.read<ChartOfAccountsBloc>().add(
                      ToggleChartAccountNodeEvent(accountCode: account.code),
                    );
                  }
                : null,
          ),
        ),
      ],
    );
  }
}
