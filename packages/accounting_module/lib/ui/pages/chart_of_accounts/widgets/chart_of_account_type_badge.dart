import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ChartOfAccountTypeBadge extends StatelessWidget {
  const ChartOfAccountTypeBadge({
    super.key,
    required this.accountType,
    this.isMobile = true,
  });

  final AccountType accountType;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    if (isMobile) {
      return _MobileTypeBadge(accountType: accountType);
    }
    return _TabletTypeBadge(accountType: accountType);
  }
}

class _MobileTypeBadge extends StatelessWidget {
  const _MobileTypeBadge({required this.accountType});

  final AccountType accountType;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final bool isDebit =
        accountType == AccountType.asset || accountType == AccountType.expense;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: isDebit ? AccrueColors.glitter : AccrueColors.papayaWhip,
        borderRadius: BorderRadius.circular(6.0),
      ),
      child: Text(
        (isDebit ? l10n.debitLabel : l10n.creditLabel).toUpperCase(),
        style: TextStyle(
          color: isDebit ? AccrueColors.palatineBlue : AccrueColors.sinopia,
          fontSize: 10.0,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _TabletTypeBadge extends StatelessWidget {
  const _TabletTypeBadge({required this.accountType});

  final AccountType accountType;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final bool isDebit =
        accountType == AccountType.asset || accountType == AccountType.expense;
    return Align(
      alignment: Alignment.centerLeft,
      child: Chip(
        label: Text(
          isDebit ? l10n.debitLabel : l10n.creditLabel,
          style: TextStyle(
            color: isDebit ? AccrueColors.palatineBlue : AccrueColors.sinopia,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: isDebit
            ? AccrueColors.glitter
            : AccrueColors.papayaWhip,
        side: BorderSide.none,
      ),
    );
  }
}
