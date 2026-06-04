import 'package:accounting_module/ui/pages/chart_of_accounts_search/widgets/chart_of_accounts_search_input.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/widgets/chart_of_accounts_search_levels_filter.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/widgets/chart_of_accounts_search_status_filter.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/widgets/chart_of_accounts_search_submit_button.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/widgets/chart_of_accounts_search_types_filter.dart';
import 'package:flutter/material.dart';

class SearchFiltersSection extends StatelessWidget {
  const SearchFiltersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16.0,
      children: [
        ChartOfAccountsSearchInput(),
        ChartOfAccountsSearchStatusFilter(),
        ChartOfAccountsSearchTypesFilter(),
        ChartOfAccountsSearchLevelsFilter(),
        ChartOfAccountsSearchSubmitButton(),
      ],
    );
  }
}
