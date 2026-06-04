import 'dart:io';

import 'package:accrue_storage/accrue_storage.dart';
import 'package:get_it/get_it.dart';

final _getIt = GetIt.I;

/// A service responsible for caching and retrieving Lottie animation files.
///
/// This class provides two main operations:
/// - **Prefetching** a Lottie file to ensure it is downloaded and cached ahead of time.
/// - **Retrieving** a cached file, downloading and caching it if not already available.
///
/// It leverages the `GetCachedFileUsecase` and `PutCachedFileUsecase`
/// use cases registered in the dependency injection container (`GetIt`).
///
/// Example usage:
/// ```dart
/// final cacheService = LottieCacheService();
/// await cacheService.prefetch('https://example.com/animation.json');
/// final file = await cacheService.getFile('https://example.com/animation.json');
/// ```
class LottieCacheService {
  /// Creates a new instance of [LottieCacheService].
  const LottieCacheService();

  /// Prefetches a Lottie file and stores it in cache if not already cached.
  ///
  /// This method retrieves the file from the given [url] and caches it locally
  /// for up to [maxAge]. The cache entry will be refreshed if the existing one
  /// is older than [maxAge].
  ///
  /// This is useful when you want to ensure a Lottie file is available
  /// before it is needed, improving load times.
  ///
  /// Example:
  /// ```dart
  /// await lottieCacheService.prefetch(
  ///   'https://example.com/intro_animation.json',
  ///   maxAge: Duration(days: 3),
  /// );
  /// ```
  Future<void> prefetch(
    String url, {
    Duration maxAge = const Duration(days: 7),
  }) async {
    final GetCachedFileUsecase getCachedFile = _getIt<GetCachedFileUsecase>();
    await getCachedFile(url, maxAge: maxAge);
  }

  /// Retrieves a Lottie file from cache or downloads it if not found.
  ///
  /// Returns a [File] object pointing to the cached file path.
  /// If the file is not already cached, it will:
  /// 1. Download the file.
  /// 2. Store it in cache using [PutCachedFileUsecase].
  /// 3. Return the newly cached file.
  ///
  /// The [maxAge] parameter defines how long a cached entry is considered valid.
  ///
  /// Example:
  /// ```dart
  /// final file = await lottieCacheService.getFile(
  ///   'https://example.com/animation.json',
  ///   maxAge: Duration(days: 5),
  /// );
  /// ```
  Future<File> getFile(
    String url, {
    Duration maxAge = const Duration(days: 7),
  }) async {
    final GetCachedFileUsecase getCachedFile = _getIt<GetCachedFileUsecase>();
    final CachedFile cached = await getCachedFile(url, maxAge: maxAge);
    if (cached.path == null) {
      final PutCachedFileUsecase put = _getIt<PutCachedFileUsecase>();
      await put(keyOrUrl: url, bytes: cached.bytes);
      final CachedFile refreshed = await getCachedFile(url, maxAge: maxAge);
      return File(refreshed.path!);
    }
    return File(cached.path!);
  }
}
