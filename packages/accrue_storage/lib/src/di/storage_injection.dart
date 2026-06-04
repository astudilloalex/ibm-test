// Wires accrue_storage services into GetIt.
// Keep this module as the single place where storage-related dependencies
// are registered for your app.
//
// Usage:
//   await StorageInjection.register(logicalFileExtension: 'json'); // e.g., for Lottie
//   // If you have a database adapter:
//   // await StorageInjection.register(databaseAdapter: SqliteDatabaseAdapter(...));
//
//   // Later (optionally), to dispose/reset:
//   // await StorageInjection.dispose();

import 'package:accrue_storage/src/application/services/secure_storage_service.dart';
import 'package:accrue_storage/src/application/usecases/cache/get_cached_file_usecase.dart';
import 'package:accrue_storage/src/application/usecases/cache/put_cached_file_usecase.dart';
import 'package:accrue_storage/src/di/database_module.dart';
import 'package:accrue_storage/src/di/storage_module.dart';
import 'package:accrue_storage/src/domain/repositories/i_file_cache_repository.dart';
import 'package:accrue_storage/src/domain/repositories/i_secure_repository.dart';
import 'package:accrue_storage/src/infrastructure/adapters/database_adapter.dart';
import 'package:accrue_storage/src/infrastructure/data_sources/secure_storage_data_source.dart';
import 'package:accrue_storage/src/infrastructure/repositories/secure_repository.dart';
import 'package:get_it/get_it.dart';

/// Centralized DI bootstrapper for the storage layer.
///
/// - Registers repositories as GetIt singletons (lazy where appropriate).
/// - Optionally registers a [DatabaseAdapter] if provided.
/// - Uses `StorageModule` and `DatabaseModule` as composition roots behind the scenes.
final class StorageInjection {
  const StorageInjection._();

  /// Registers storage dependencies in GetIt.
  ///
  /// - [logicalFileExtension]: extension for logical-key cached files (e.g., 'json' for Lottie).
  /// - [databaseAdapter]: optional local DB engine (SQLite/Hive/Isar/ObjectBox) unified by [DatabaseAdapter].
  /// - [overrideExisting]: if `true`, replaces existing registrations (use with caution).
  static Future<void> register({
    String logicalFileExtension = 'bin',
    DatabaseAdapter? databaseAdapter,
    bool overrideExisting = false,
  }) async {
    final getIt = GetIt.instance;

    // ---- File cache repository (flutter_cache_manager + filesystem) ----
    _registerLazySingleton<IFileCacheRepository>(
      getIt,
      () => StorageModule.provideFileCacheRepository(
        logicalFileExtension: logicalFileExtension,
      ),
      override: overrideExisting,
    );

    _registerLazySingleton<ISecureRepository>(
      getIt,
      () => const SecureRepository(SecureStorageDataSource()),
      override: overrideExisting,
    );

    // ---- Optional: database adapter (SQLite/Hive/Isar/ObjectBox) ----
    if (databaseAdapter != null) {
      // Initialize the composition root and expose the adapter through GetIt.
      DatabaseModule.adapter = databaseAdapter;
      _registerSingleton<DatabaseAdapter>(
        getIt,
        DatabaseModule.provideDatabaseAdapter,
        override: overrideExisting,
      );
    }

    // ---- Optional: use cases (register as factories) ----
    _registerFactory<GetCachedFileUsecase>(
      getIt,
      () => GetCachedFileUsecase(getIt<IFileCacheRepository>()),
      override: overrideExisting,
    );

    _registerFactory<PutCachedFileUsecase>(
      getIt,
      () => PutCachedFileUsecase(getIt<IFileCacheRepository>()),
      override: overrideExisting,
    );

    _registerFactory<SecureStorageService>(
      getIt,
      () => SecureStorageService(getIt<ISecureRepository>()),
      override: overrideExisting,
    );
  }

  /// Disposes resources related to the storage layer and clears composition roots.
  ///
  /// Notes:
  /// - GetIt registrations remain unless you manually unregister them.
  /// - This method closes/disposes engines that support it (e.g., DatabaseModule).
  static Future<void> dispose() async {
    await DatabaseModule.dispose();
    StorageModule.reset();
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Registers a lazy singleton if not already registered, or overrides if requested.
  static void _registerLazySingleton<T extends Object>(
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
  static void _registerSingleton<T extends Object>(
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
  static void _registerFactory<T extends Object>(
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
