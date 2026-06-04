// lib/src/domain/repositories/i_file_cache_repository.dart
//
// Defines the contract for caching binary files (e.g., images, PDFs, Lottie animations).
// This interface abstracts all cache storage mechanisms (disk, database, memory, etc.)
// and allows upper layers to work independently from concrete implementations.

import 'package:accrue_storage/src/domain/entities/cached_file.dart';

/// Abstraction for a repository that handles cached binary files.
///
/// A `FileCacheRepository` is responsible for retrieving, storing,
/// updating, and clearing cached files from local storage.
/// The actual persistence mechanism (filesystem, database, etc.)
/// is defined in the infrastructure layer.

abstract class IFileCacheRepository {
  const IFileCacheRepository();

  /// Retrieves a cached file by its [url] or logical key.
  ///
  /// - If the file exists and is valid (not expired), it returns the cached file.
  /// - If the file is missing or expired, the implementation may refresh or throw.
  ///
  /// [maxAge] can override the repository’s default time-to-live (TTL).
  Future<CachedFile> get(String urlOrKey, {Duration? maxAge});

  /// Saves or replaces a cached file manually.
  ///
  /// The [keyOrUrl] can represent a network URL or a custom cache key.
  /// The [bytes] represent the binary data to persist.
  Future<void> put(String keyOrUrl, List<int> bytes);

  /// Removes a single cached entry identified by its [keyOrUrl].
  Future<void> remove(String keyOrUrl);

  /// Clears all cached files (use with caution).
  Future<void> clear();
}
