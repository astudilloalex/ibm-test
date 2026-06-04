import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

enum _ChartOfAccountAction { edit, addSubaccount }

class ChartOfAccountActions extends StatelessWidget {
  const ChartOfAccountActions({
    super.key,
    required this.chartOfAccount,
    this.onEdit,
    this.onAddSubaccount,
  });

  final ChartOfAccount chartOfAccount;
  final VoidCallback? onEdit;
  final VoidCallback? onAddSubaccount;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    return PopupMenuButton<_ChartOfAccountAction>(
      enabled: chartOfAccount.active,
      tooltip: l10n.actions,
      offset: const Offset(0, 40),
      padding: EdgeInsets.zero,
      color: AccrueColors.surface,
      elevation: AccrueSpacing.elevationLg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AccrueSpacing.radiusXl),
        side: const BorderSide(color: AccrueColors.border),
      ),
      icon: Icon(
        Icons.more_horiz,
        size: 20.0,
        color: chartOfAccount.active
            ? AccrueColors.textSecondary
            : Theme.of(context).disabledColor,
      ),
      onSelected: (action) {
        switch (action) {
          case _ChartOfAccountAction.edit:
            onEdit?.call();
          case _ChartOfAccountAction.addSubaccount:
            onAddSubaccount?.call();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem<_ChartOfAccountAction>(
          value: _ChartOfAccountAction.edit,
          height: 44.0,
          child: _ChartOfAccountActionItem(
            icon: AccrueIcons.edit,
            label: l10n.edit,
          ),
        ),
        PopupMenuItem<_ChartOfAccountAction>(
          value: _ChartOfAccountAction.addSubaccount,
          height: 44.0,
          child: _ChartOfAccountActionItem(
            icon: AccrueIcons.add,
            label: l10n.addSubaccount,
          ),
        ),
      ],
    );
  }
}

class _ChartOfAccountActionItem extends StatelessWidget {
  const _ChartOfAccountActionItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 170.0,
      child: Row(
        children: [
          Icon(icon, size: 20.0, color: AccrueColors.textPrimary),
          const SizedBox(width: AccrueSpacing.md),
          Text(label, style: AccrueTypography.titleMedium),
        ],
      ),
    );
  }
}
