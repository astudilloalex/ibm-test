import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_mode.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

String chartOfAccountFormTitle(
  AppLocalizations l10n,
  ChartOfAccountFormMode mode,
) {
  switch (mode) {
    case ChartOfAccountFormMode.create:
      return l10n.newAccount;
    case ChartOfAccountFormMode.edit:
      return l10n.editAccount;
    case ChartOfAccountFormMode.addSubaccount:
      return l10n.addSubaccount;
  }
}

String chartOfAccountFormSubtitle(
  AppLocalizations l10n,
  ChartOfAccountFormMode mode,
) {
  switch (mode) {
    case ChartOfAccountFormMode.create:
      return l10n.configureNewAccountDetails;
    case ChartOfAccountFormMode.edit:
      return l10n.updateAccountDetails;
    case ChartOfAccountFormMode.addSubaccount:
      return l10n.configureNewSubaccountDetails;
  }
}

String chartOfAccountTypeLabel(AppLocalizations l10n, AccountType accountType) {
  switch (accountType) {
    case AccountType.asset:
      return l10n.assetLabel;
    case AccountType.liability:
      return l10n.liabilityLabel;
    case AccountType.equity:
      return l10n.equityLabel;
    case AccountType.income:
      return l10n.incomeLabel;
    case AccountType.expense:
      return l10n.expenseLabel;
    case AccountType.otherComprehensiveIncome:
      return l10n.ociLabel;
  }
}

InputDecoration buildChartOfAccountFormInputDecoration(
  BuildContext context, {
  String? hintText,
  Widget? prefixIcon,
  Widget? suffixIcon,
}) {
  const BorderSide borderSide = BorderSide(color: AccrueColors.border);
  return InputDecoration(
    hintText: hintText,
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: AccrueColors.background,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AccrueSpacing.lg,
      vertical: AccrueSpacing.lg,
    ),
    hintStyle: AccrueTypography.bodyMedium.copyWith(
      color: Theme.of(context).disabledColor,
    ),
    enabledBorder: const OutlineInputBorder(
      borderSide: borderSide,
      borderRadius: BorderRadius.all(Radius.circular(AccrueSpacing.radiusLg)),
    ),
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: AccrueColors.primary),
      borderRadius: BorderRadius.all(Radius.circular(AccrueSpacing.radiusLg)),
    ),
    errorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: AccrueColors.error),
      borderRadius: BorderRadius.all(Radius.circular(AccrueSpacing.radiusLg)),
    ),
    focusedErrorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: AccrueColors.error),
      borderRadius: BorderRadius.all(Radius.circular(AccrueSpacing.radiusLg)),
    ),
  );
}

class ChartOfAccountFormFieldLabel extends StatelessWidget {
  const ChartOfAccountFormFieldLabel({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: AccrueTypography.labelLarge.copyWith(fontWeight: FontWeight.w700),
    );
  }
}
