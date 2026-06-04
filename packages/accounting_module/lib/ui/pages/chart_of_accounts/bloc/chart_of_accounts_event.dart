import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_config.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

sealed class ChartOfAccountsEvent extends Equatable {
  const ChartOfAccountsEvent();
}

final class InitChartOfAccountsEvent extends ChartOfAccountsEvent {
  const InitChartOfAccountsEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class RefreshChartOfAccountsEvent extends ChartOfAccountsEvent {
  const RefreshChartOfAccountsEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class ToggleChartAccountNodeEvent extends ChartOfAccountsEvent {
  const ToggleChartAccountNodeEvent({required this.accountCode});

  final String accountCode;

  @override
  List<Object?> get props => <Object?>[accountCode];
}

final class RetryLoadChartAccountChildrenEvent extends ChartOfAccountsEvent {
  const RetryLoadChartAccountChildrenEvent({required this.accountCode});

  final String accountCode;

  @override
  List<Object?> get props => <Object?>[accountCode];
}

final class ToggleActiveChartAccountEvent extends ChartOfAccountsEvent {
  const ToggleActiveChartAccountEvent({
    required this.accountCode,
    this.includeChildren = false,
  });

  final String accountCode;
  final bool includeChildren;

  @override
  List<Object?> get props => <Object?>[accountCode, includeChildren];
}

final class OpenChartOfAccountFormDrawerEvent extends ChartOfAccountsEvent {
  const OpenChartOfAccountFormDrawerEvent({required this.config});

  final ChartOfAccountFormConfig config;

  @override
  List<Object?> get props => <Object?>[config];
}

final class ChartOfAccountFormDrawerChangedEvent extends ChartOfAccountsEvent {
  const ChartOfAccountFormDrawerChangedEvent({required this.isOpened});

  final bool isOpened;

  @override
  List<Object?> get props => <Object?>[isOpened];
}

final class ChartAccountSavedEvent extends ChartOfAccountsEvent {
  const ChartAccountSavedEvent({required this.account});

  final ChartOfAccount account;

  @override
  List<Object?> get props => <Object?>[account];
}

final class OpenChartOfAccountsSearchDrawerEvent extends ChartOfAccountsEvent {
  const OpenChartOfAccountsSearchDrawerEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class ChartOfAccountsSearchDrawerChangedEvent extends ChartOfAccountsEvent {
  const ChartOfAccountsSearchDrawerChangedEvent({required this.isOpened});

  final bool isOpened;

  @override
  List<Object?> get props => <Object?>[isOpened];
}
