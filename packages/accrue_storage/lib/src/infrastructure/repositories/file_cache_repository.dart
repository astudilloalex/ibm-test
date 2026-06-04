// lib/src/infrastructure/repositories/file_cache_repository_impl.dart
//
// Production-ready implementation of FileCacheRepository.
// Combines two strategies:
//  1) For HTTP/HTTPS inputs -> delegates to flutter_cache_manager via CacheManagerDataSource.
//  2) For logical keys (non-URL) -> uses FileSystemDataSource with a normalized CacheKey.
//
// Behavior notes:
//  - maxAge: When provided for URL inputs, the repo checks file mtime and
//    forces a refresh (delete & re-fetch) if the entry is older than maxAge.
//  - For logical keys, if maxAge is set and the file is expired, the repo deletes
//    the file and throws, because there is no fetcher to refresh automatically.
//  - put/remove/clear manage both URL-backed and key-backed entries where applicable.

import 'dart:io';
import 'dart:typed_data';

import 'package:accrue_storage/src/domain/entities/cached_file.dart';
import 'package:accrue_storage/src/domain/repositories/i_file_cache_repository.dart';
import 'package:accrue_storage/src/domain/value_objects/cache_key.dart';
import 'package:accrue_storage/src/infrastructure/data_sources/cache_manager_data_source.dart';
import 'package:accrue_storage/src/infrastructure/data_sources/file_system_data_source.dart';

/// Concrete implementation of [IFileCacheRepository].
///
/// This class is the single entry point for file caching concerns in the
/// infrastructure layer. It abstracts flutter-specific cache behaviors and
/// local filesystem storage behind a clean domain contract.
class FileCacheRepository implements IFileCacheRepository {
  const FileCacheRepository(
    this._cacheManager,
    this._fileSystem, {
    this.logicalFileExtension = 'bin',
  });

  final CacheManagerDataSource _cacheManager;
  final FileSystemDataSource _fileSystem;

  /// Optional file extension used for logical-key storage (non-URL entries).
  /// Default is `.bin` to remain generic. Use `.json` for Lottie if desired.
  final String logicalFileExtension;

  @override
  Future<void> clear() async {
    // Clear both: flutter_cache_manager storage and our logical-key folder.
    await _cacheManager.clear();
    await _fileSystem.clearAll();
  }

  @override
  Future<CachedFile> get(String urlOrKey, {Duration? maxAge}) async {
    final bool isUrl = _looksLikeUrl(urlOrKey);
    if (isUrl) {
      // Strategy (1): Delegate to flutter_cache_manager
      final file = await _cacheManager.getFile(urlOrKey);

      if (maxAge == null) return CachedFile.fromFile(file);

      final FileStat stat = await file.stat();
      final bool isExpired = DateTime.now().difference(stat.modified) > maxAge;

      if (!isExpired) return CachedFile.fromFile(file);
      // Force refresh: delete the stale file then re-fetch.
      try {
        if (await file.exists()) {
          await file.delete();
        }
      } catch (_) {
        // Ignore deletion errors; we'll attempt to re-fetch anyway.
      }
      final refreshed = await _cacheManager.getFile(urlOrKey);
      return CachedFile.fromFile(refreshed);
    }

    // Strategy (2): Logical key stored on the filesystem.
    final String key = CacheKey(urlOrKey).value;
    final String fileName = '$key.$logicalFileExtension';
    final String path = await _fileSystem.resolvePath(fileName);

    final File file = File(path);
    if (!await file.exists()) {
      throw FileSystemException('Logical cache entry not found', path);
    }

    // TTL only applies if provided. Without a fetcher, expired entries are deleted and surfaced as errors.
    if (maxAge != null) {
      final FileStat stat = await file.stat();
      final bool isExpired = DateTime.now().difference(stat.modified) > maxAge;
      if (isExpired) {
        try {
          await file.delete();
        } catch (_) {
          // If deletion fails, still treat as expired.
        }
        throw FileSystemException('Logical cache entry expired', path);
      }
    }

    return CachedFile.fromFile(file);
  }

  @override
  Future<void> put(String keyOrUrl, List<int> bytes) async {
    final bool isUrl = _looksLikeUrl(keyOrUrl);
    if (isUrl) {
      // For URL entries, we cannot push bytes into flutter_cache_manager directly.
      // Instead, we store them as a logical-key fallback using a normalized key.
      final key = CacheKey(keyOrUrl).value;
      final fileName = '$key.$logicalFileExtension';
      await _fileSystem.writeFile(fileName, Uint8List.fromList(bytes));
      return;
    }

    // Logical key path (preferred for app-generated content or manual seeding).
    final key = CacheKey(keyOrUrl).value;
    final fileName = '$key.$logicalFileExtension';
    await _fileSystem.writeFile(fileName, Uint8List.fromList(bytes));
  }

  @override
  Future<void> remove(String keyOrUrl) async {
    final bool isUrl = _looksLikeUrl(keyOrUrl);
    if (isUrl) {
      // Best-effort removal for URL entries:
      // 1) Try to locate the cached file via cache_manager and delete it.
      // 2) Also remove any logical-key fallback we may have stored for the same URL.
      try {
        final File file = await _cacheManager.getFile(keyOrUrl);
        if (await file.exists()) {
          await file.delete();
        }
      } catch (_) {
        // Ignore lookup/removal issues to keep this idempotent.
      }
      // Remove logical fallback (if created via put)
      final fallbackKey = CacheKey(keyOrUrl).value;
      final fallbackName = '$fallbackKey.$logicalFileExtension';
      final fallbackPath = await _fileSystem.resolvePath(fallbackName);
      await _fileSystem.deleteFile(fallbackPath);
      return;
    }

    // Logical key entry removal
    final key = CacheKey(keyOrUrl).value;
    final fileName = '$key.$logicalFileExtension';
    final path = await _fileSystem.resolvePath(fileName);
    await _fileSystem.deleteFile(path);
  }

  /// Heuristic to determine if [s] looks like an absolute HTTP/HTTPS URL.
  bool _looksLikeUrl(String s) {
    final uri = Uri.tryParse(s);
    if (uri == null) return false;
    return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
  }
}
