import 'package:get_it/get_it.dart';

class InjectionUtil {
  const InjectionUtil._();

  static void registerLazySingleton<T extends Object>(
    GetIt getIt,
    T Function() factory, {
    bool override = false,
  }) {
    final isRegistered = getIt.isRegistered<T>();
    if (isRegistered && !override) return;
    if (isRegistered && override) {
      getIt.unregister<T>();
    }
    getIt.registerLazySingleton<T>(factory);
  }

  /// Registers a singleton instance (eager) or overrides if requested.
  static void registerSingleton<T extends Object>(
    GetIt getIt,
    T instance, {
    bool override = false,
  }) {
    final isRegistered = getIt.isRegistered<T>();
    if (isRegistered && !override) return;
    if (isRegistered && override) {
      getIt.unregister<T>();
    }
    getIt.registerSingleton<T>(instance);
  }

  /// Registers a factory (new instance per request) or overrides if requested.
  static void registerFactory<T extends Object>(
    GetIt getIt,
    T Function() factory, {
    bool override = false,
  }) {
    final isRegistered = getIt.isRegistered<T>();
    if (isRegistered && !override) return;
    if (isRegistered && override) {
      getIt.unregister<T>();
    }
    getIt.registerFactory<T>(factory);
  }
}
