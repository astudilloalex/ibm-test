import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:get_it/get_it.dart';
import 'package:subscription_module/src/application/subscription_plan_service.dart';
import 'package:subscription_module/src/application/subscription_service.dart';
import 'package:subscription_module/src/domain/repositories/i_subscription_plan_repository.dart';
import 'package:subscription_module/src/domain/repositories/i_subscription_repository.dart';
import 'package:subscription_module/src/infrastructure/repositories/http_subscription_plan_repository.dart';
import 'package:subscription_module/src/infrastructure/repositories/http_subscription_repository.dart';

class SubscriptionModuleInjection {
  const SubscriptionModuleInjection._();

  static Future<void> register({bool overrideExisting = false}) async {
    final GetIt getIt = GetIt.I;

    // Repositories
    InjectionUtil.registerLazySingleton<ISubscriptionPlanRepository>(
      getIt,
      () => HttpSubscriptionPlanRepository(getIt<HttpClient>()),
    );
    InjectionUtil.registerLazySingleton<ISubscriptionRepository>(
      getIt,
      () => HttpSubscriptionRepository(getIt<HttpClient>()),
      override: overrideExisting,
    );

    // Services
    InjectionUtil.registerFactory<SubscriptionPlanService>(
      getIt,
      () => SubscriptionPlanService(getIt<ISubscriptionPlanRepository>()),
    );
    InjectionUtil.registerFactory<SubscriptionService>(
      getIt,
      () => SubscriptionService(getIt<ISubscriptionRepository>()),
      override: overrideExisting,
    );
  }
}
