import 'package:accrue_core/accrue_core.dart';

abstract class AccountingRouteName {
  const AccountingRouteName._();

  static const String chartOfAccounts = AccrueRouteName.chartOfAccounts;
  static const String chartOfAccountsForm = AccrueRouteName.chartOfAccountsForm;
  static const String chartOfAccountsSearch = AccrueRouteName.chartOfAccountsSearch;
}

abstract class AccountingRoutePath {
  const AccountingRoutePath._();

  static const String chartOfAccounts = AccrueRoutePath.chartOfAccounts;
  static const String chartOfAccountsForm = AccrueRoutePath.chartOfAccountsForm;
  static const String chartOfAccountsSearch = AccrueRoutePath.chartOfAccountsSearch;
}
