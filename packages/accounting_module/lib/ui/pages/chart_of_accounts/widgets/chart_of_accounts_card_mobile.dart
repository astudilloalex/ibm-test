import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/models/chart_of_account_visible_item.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_account_actions.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_account_type_badge.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountsCardMobile extends StatelessWidget {
  const ChartOfAccountsCardMobile({
    super.key,
    required this.chartOfAccount,
    required this.onEditAccountTap,
    required this.onAddSubaccountTap,
  });

  final ChartOfAccountVisibleItem chartOfAccount;
  final ValueChanged<ChartOfAccount> onEditAccountTap;
  final ValueChanged<ChartOfAccount> onAddSubaccountTap;

  static const double _indentPerLevel = 16.0;
  static const double _iconSize = 28.0;

  @override
  Widget build(BuildContext context) {
    final ChartOfAccount account = chartOfAccount.chartOfAccount;
    final double indent = chartOfAccount.depth * _indentPerLevel;
    final bool isDebit =
        account.accountType == AccountType.asset ||
        account.accountType == AccountType.expense;
    final Color iconColor = isDebit
        ? AccrueColors.primaryLight
        : AccrueColors.sinopia;
    return InkWell(
      onTap:
          account.hasChildren &&
              !chartOfAccount.isLoadingChildren &&
              account.active
          ? () => context.read<ChartOfAccountsBloc>().add(
              ToggleChartAccountNodeEvent(accountCode: account.code),
            )
          : null,
      child: Padding(
        padding: EdgeInsets.only(
          left: 12.0 + indent,
          right: 4.0,
          top: 10.0,
          bottom: 10.0,
        ),
        child: Row(
          children: [
            Icon(
              account.hasChildren
                  ? Icons.folder_rounded
                  : Icons.description_outlined,
              color: account.active
                  ? iconColor
                  : Theme.of(context).disabledColor,
              size: _iconSize,
            ),
            const SizedBox(width: 10.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${account.customCode}  ${account.name}',
                    style: TextStyle(
                      fontWeight: chartOfAccount.isExpanded
                          ? FontWeight.bold
                          : FontWeight.w500,
                      fontSize: 14.0,
                      color: account.active
                          ? null
                          : Theme.of(context).disabledColor,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4.0),
                  Wrap(
                    spacing: 6.0,
                    runSpacing: 4.0,
                    children: [
                      ChartOfAccountTypeBadge(accountType: account.accountType),
                      if (!account.active) const _InactiveBadge(),
                    ],
                  ),
                ],
              ),
            ),
            _MobileCardTrailing(
              chartOfAccount: chartOfAccount,
              onEditAccountTap: onEditAccountTap,
              onAddSubaccountTap: onAddSubaccountTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _MobileCardTrailing extends StatelessWidget {
  const _MobileCardTrailing({
    required this.chartOfAccount,
    required this.onEditAccountTap,
    required this.onAddSubaccountTap,
  });

  final ChartOfAccountVisibleItem chartOfAccount;
  final ValueChanged<ChartOfAccount> onEditAccountTap;
  final ValueChanged<ChartOfAccount> onAddSubaccountTap;

  @override
  Widget build(BuildContext context) {
    if (chartOfAccount.isLoadingChildren) {
      return const Padding(
        padding: EdgeInsets.all(12.0),
        child: SizedBox(
          width: 18.0,
          height: 18.0,
          child: CircularProgressIndicator.adaptive(strokeWidth: 2),
        ),
      );
    }
    final ChartOfAccount account = chartOfAccount.chartOfAccount;
    if (account.hasChildren) {
      return Icon(
        chartOfAccount.isExpanded
            ? Icons.expand_more_rounded
            : Icons.chevron_right_rounded,
        color: account.active ? null : Theme.of(context).disabledColor,
      );
    }
    return ChartOfAccountActions(
      chartOfAccount: account,
      onEdit: () => onEditAccountTap(account),
      onAddSubaccount: () => onAddSubaccountTap(account),
    );
  }
}

class _InactiveBadge extends StatelessWidget {
  const _InactiveBadge();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: AccrueColors.slate200,
        borderRadius: BorderRadius.circular(6.0),
      ),
      child: Text(
        l10n.inactive.toUpperCase(),
        style: const TextStyle(
          color: AccrueColors.textTertiary,
          fontSize: 10.0,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
