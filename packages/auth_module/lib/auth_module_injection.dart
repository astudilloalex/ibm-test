import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:auth_module/src/application/auth_session_provider.dart';
import 'package:auth_module/src/application/user_service.dart';
import 'package:auth_module/src/domain/repositories/i_user_repository.dart';
import 'package:auth_module/src/infrastructure/repositories/http_user_repository.dart';
import 'package:get_it/get_it.dart';

class AuthModuleInjection {
  const AuthModuleInjection._();

  static Future<void> register({bool overrideExisting = false}) async {
    final GetIt getIt = GetIt.I;

    InjectionUtil.registerLazySingleton<IUserRepository>(
      getIt,
      () => HttpUserRepository(getIt<HttpClient>()),
    );

    InjectionUtil.registerFactory<UserService>(
      getIt,
      () => UserService(getIt<IUserRepository>()),
    );

    InjectionUtil.registerLazySingleton<AuthSessionProvider>(
      getIt,
      () => AuthSessionProvider(),
    );
  }
}
