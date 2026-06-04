import 'package:accounting_module/src/application/chart_of_accounts_service.dart';
import 'package:accounting_module/src/domain/repositories/i_chart_of_accounts_repository.dart';
import 'package:accounting_module/src/infrastructure/repositories/http_chart_of_accounts_repository.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:get_it/get_it.dart';

class AccountingModuleInjection {
  const AccountingModuleInjection._();

  static Future<void> register({bool overrideExisting = false}) async {
    final GetIt getIt = GetIt.I;

    InjectionUtil.registerLazySingleton<IChartOfAccountsRepository>(
      getIt,
      () => HttpChartOfAccountsRepository(getIt<HttpClient>()),
      override: overrideExisting,
    );

    InjectionUtil.registerFactory<ChartOfAccountsService>(
      getIt,
      () => ChartOfAccountsService(getIt<IChartOfAccountsRepository>()),
      override: overrideExisting,
    );
  }
}
