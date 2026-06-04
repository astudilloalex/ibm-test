import 'package:accounting_module/ui/pages/chart_of_account_form/models/chart_of_account_form_mode.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

final class ChartOfAccountFormConfig extends Equatable {
  const ChartOfAccountFormConfig({required this.mode, this.chartOfAccount});

  const ChartOfAccountFormConfig.create()
    : mode = ChartOfAccountFormMode.create,
      chartOfAccount = null;

  const ChartOfAccountFormConfig.edit(ChartOfAccount account)
    : mode = ChartOfAccountFormMode.edit,
      chartOfAccount = account;

  const ChartOfAccountFormConfig.addSubaccount(ChartOfAccount account)
    : mode = ChartOfAccountFormMode.addSubaccount,
      chartOfAccount = account;

  final ChartOfAccountFormMode mode;
  final ChartOfAccount? chartOfAccount;

  @override
  List<Object?> get props => <Object?>[mode, chartOfAccount?.code];
}
