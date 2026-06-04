import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ChartOfAccountParentSuggestions extends StatelessWidget {
  const ChartOfAccountParentSuggestions({
    super.key,
    required this.accounts,
    required this.onSelected,
  });

  final List<ChartOfAccount> accounts;
  final ValueChanged<ChartOfAccount> onSelected;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        color: AccrueColors.surface,
        border: Border.all(color: AccrueColors.border),
        borderRadius: BorderRadius.circular(AccrueSpacing.radiusLg),
      ),
      child: accounts.isEmpty
          ? Padding(
              padding: const EdgeInsets.all(AccrueSpacing.lg),
              child: Text(
                l10n.noParentAccountsFound,
                style: AccrueTypography.bodyMedium.copyWith(
                  color: AccrueColors.textSecondary,
                ),
              ),
            )
          : ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: accounts.length > 5 ? 5 : accounts.length,
              separatorBuilder: (context, index) =>
                  const Divider(height: 1.0, color: AccrueColors.border),
              itemBuilder: (context, index) {
                final ChartOfAccount account = accounts[index];
                return ListTile(
                  leading: const Icon(
                    Icons.account_tree_outlined,
                    size: 18.0,
                    color: AccrueColors.textSecondary,
                  ),
                  title: Text(account.name),
                  subtitle: Text(account.customCode),
                  onTap: () => onSelected(account),
                );
              },
            ),
    );
  }
}
