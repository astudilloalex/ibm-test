// Wraps the flutter_cache_manager library into a clean, testable abstraction.
// This isolates Flutter-specific dependencies from the domain layer.
import 'dart:io';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// Thin abstraction over [DefaultCacheManager].
///
/// This class acts as a bridge between the domain repositories
/// and the Flutter plugin `flutter_cache_manager`, providing
/// a uniform API for retrieving and clearing cached files.
class CacheManagerDataSource {
  final BaseCacheManager _manager;

  /// Optionally inject a custom [BaseCacheManager] for testing.
  CacheManagerDataSource({BaseCacheManager? manager})
    : _manager = manager ?? DefaultCacheManager();

  /// Retrieves a single cached file by its [url].
  ///
  /// Downloads the file from network if not present in cache.
  Future<File> getFile(String url) => _manager.getSingleFile(url);

  /// Removes all files managed by the cache.
  Future<void> clear() => _manager.emptyCache();
}
