// Global composition root for storage-related services.
// This module wires repositories with their data sources and exposes
// lazily-created singletons. It is framework-agnostic (no get_it import).
//
// If you use GetIt/Riverpod, call the `provide*()` getters during bootstrap,
// or forward these instances to your DI container of choice.

import 'package:accrue_storage/src/domain/repositories/i_file_cache_repository.dart';
import 'package:accrue_storage/src/infrastructure/data_sources/cache_manager_data_source.dart';
import 'package:accrue_storage/src/infrastructure/data_sources/file_system_data_source.dart';
import 'package:accrue_storage/src/infrastructure/data_sources/secure_storage_data_source.dart';
import 'package:accrue_storage/src/infrastructure/data_sources/shared_prefs_data_source.dart';
import 'package:accrue_storage/src/infrastructure/repositories/file_cache_repository.dart';

/// StorageModule provides lazily-instantiated singletons for the storage layer.
///
/// You can either:
/// 1) Use the `provide*()` getters directly; or
/// 2) Pull the instances and register them in your own DI container.
class StorageModule {
  StorageModule._();

  static FileSystemDataSource? _fileSystemDataSource;
  static CacheManagerDataSource? _cacheManagerDataSource;
  static SharedPrefsDataSource? _prefsDataSource;
  static SecureStorageDataSource? _secureDataSource;

  static IFileCacheRepository? _fileCacheRepository;

  /// Override defaults with custom data sources (useful for tests).
  static void configure({
    FileSystemDataSource? fileSystem,
    CacheManagerDataSource? cacheManager,
    SharedPrefsDataSource? sharedPrefs,
    SecureStorageDataSource? secureStorage,
  }) {
    _fileSystemDataSource = fileSystem ?? _fileSystemDataSource;
    _cacheManagerDataSource = cacheManager ?? _cacheManagerDataSource;
    _prefsDataSource = sharedPrefs ?? _prefsDataSource;
    _secureDataSource = secureStorage ?? _secureDataSource;

    // Reset constructed repositories to rebuild with new data sources.
    _fileCacheRepository = null;
  }

  /// Provides a singleton FileSystemDataSource.
  static FileSystemDataSource get provideFileSystemDataSource =>
      _fileSystemDataSource ??= const FileSystemDataSource();

  /// Provides a singleton CacheManagerDataSource.
  static CacheManagerDataSource get provideCacheManagerDataSource =>
      _cacheManagerDataSource ??= CacheManagerDataSource();

  /// Provides a singleton SharedPrefsDataSource.
  static SharedPrefsDataSource get provideSharedPrefsDataSource =>
      _prefsDataSource ??= const SharedPrefsDataSource();

  /// Provides a singleton SecureStorageDataSource.
  static SecureStorageDataSource get provideSecureStorageDataSource =>
      _secureDataSource ??= const SecureStorageDataSource();

  /// Provides a singleton FileCacheRepository.
  ///
  /// [logicalFileExtension] lets you pick the extension for logical-key files.
  /// For Lottie JSONs, pass `'json'`.
  static IFileCacheRepository provideFileCacheRepository({
    String logicalFileExtension = 'bin',
  }) {
    return _fileCacheRepository ??= FileCacheRepository(
      provideCacheManagerDataSource,
      provideFileSystemDataSource,
      logicalFileExtension: logicalFileExtension,
    );
  }

  /// Clears constructed singletons (useful for hot-reload/tests).
  static void reset() {
    _fileSystemDataSource = null;
    _cacheManagerDataSource = null;
    _prefsDataSource = null;
    _secureDataSource = null;
    _fileCacheRepository = null;
  }
}
