import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/bloc/chart_of_accounts_state.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/models/chart_of_accounts_table_columns.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_accounts_card.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts/widgets/chart_of_accounts_table_header.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChartOfAccountsList extends StatelessWidget {
  const ChartOfAccountsList({
    super.key,
    required this.onEditAccountTap,
    required this.onAddSubaccountTap,
  });

  final ValueChanged<ChartOfAccount> onEditAccountTap;
  final ValueChanged<ChartOfAccount> onAddSubaccountTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: CustomScrollView(
        slivers: [
          if (!context.isMobileScreen && !context.isWatchScreen)
            PinnedHeaderSliver(
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).extension<AppColorExtension>()!.tableHeaderBackground,
                  border: const Border(
                    bottom: BorderSide(color: AccrueColors.slate200),
                    left: BorderSide(color: AccrueColors.slate200),
                    right: BorderSide(color: AccrueColors.slate200),
                  ),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ChartOfAccountsTableHeader(
                    columns: context.isDesktopScreen
                        ? const ChartOfAccountsTableColumns.desktop()
                        : const ChartOfAccountsTableColumns.tablet(),
                  ),
                ),
              ),
            ),
          BlocBuilder<ChartOfAccountsBloc, ChartOfAccountsState>(
            builder: (context, state) {
              final columns = context.isDesktopScreen
                  ? const ChartOfAccountsTableColumns.desktop()
                  : const ChartOfAccountsTableColumns.tablet();
              return SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  return ChartOfAccountsCard(
                    chartOfAccount: state.visibleItems[index],
                    columns: columns,
                    onEditAccountTap: onEditAccountTap,
                    onAddSubaccountTap: onAddSubaccountTap,
                  );
                }, childCount: state.visibleItems.length),
              );
            },
          ),
        ],
      ),
    );
  }
}
