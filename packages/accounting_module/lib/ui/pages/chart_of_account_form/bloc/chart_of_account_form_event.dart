import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_config.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

sealed class ChartOfAccountFormEvent extends Equatable {
  const ChartOfAccountFormEvent();
}

final class InitializeChartOfAccountFormEvent extends ChartOfAccountFormEvent {
  const InitializeChartOfAccountFormEvent({required this.config});

  final ChartOfAccountFormConfig config;

  @override
  List<Object?> get props => <Object?>[config];
}

final class RetryLoadParentAccountsEvent extends ChartOfAccountFormEvent {
  const RetryLoadParentAccountsEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class AccountTypeChangedEvent extends ChartOfAccountFormEvent {
  const AccountTypeChangedEvent(this.accountType);

  final AccountType? accountType;

  @override
  List<Object?> get props => <Object?>[accountType];
}

final class ParentAccountQueryChangedEvent extends ChartOfAccountFormEvent {
  const ParentAccountQueryChangedEvent(this.query);

  final String query;

  @override
  List<Object?> get props => <Object?>[query];
}

final class ParentAccountSelectedEvent extends ChartOfAccountFormEvent {
  const ParentAccountSelectedEvent(this.account);

  final ChartOfAccount? account;

  @override
  List<Object?> get props => <Object?>[account?.code];
}

final class SubmitChartOfAccountFormEvent extends ChartOfAccountFormEvent {
  const SubmitChartOfAccountFormEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class ImportChartOfAccountsFromExcelEvent
    extends ChartOfAccountFormEvent {
  const ImportChartOfAccountsFromExcelEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class SearchParentAccountsEvent extends ChartOfAccountFormEvent {
  const SearchParentAccountsEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class ClearParentAccountQueryEvent extends ChartOfAccountFormEvent {
  const ClearParentAccountQueryEvent();

  @override
  List<Object?> get props => const <Object?>[];
}
