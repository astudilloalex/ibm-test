import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/src/domain/enums/account_type.dart';

extension AccountTypeExtension on AccountType {
  String label(AppLocalizations l10n) {
    switch (this) {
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
}
