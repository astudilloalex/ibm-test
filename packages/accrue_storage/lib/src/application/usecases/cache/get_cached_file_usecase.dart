// lib/src/application/usecases/cache/get_cached_file.dart
//
// Use case: Retrieve a cached file (image, PDF, Lottie, etc.).
// This orchestrates the domain repository and centralizes policy such as
// default TTL (maxAge) and basic input validation.
// Pure Dart (no Flutter deps).

import 'package:accrue_storage/src/domain/entities/cached_file.dart';
import 'package:accrue_storage/src/domain/repositories/i_file_cache_repository.dart';

/// Retrieves a cached file by URL or logical key.
///
/// This use case coordinates with [IFileCacheRepository] and applies
/// a default TTL (maxAge) if provided at construction time.
/// UI or feature layers should depend on this use case rather than
/// calling repositories directly to keep policies centralized.
class GetCachedFileUsecase {
  /// Creates a new instance of [GetCachedFileUsecase].
  ///
  /// - [_repository]: the domain repository for cached files.
  /// - [defaultMaxAge]: optional default TTL applied to lookups.
  const GetCachedFileUsecase(this._repository, {Duration? defaultMaxAge})
    : _defaultMaxAge = defaultMaxAge;

  /// Backing repository that knows how to access the cache.
  final IFileCacheRepository _repository;

  /// Optional default TTL. If set, it will be used whenever the caller
  /// does not specify a [maxAge] explicitly.
  final Duration? _defaultMaxAge;

  /// Execute the use case.
  ///
  /// - [urlOrKey]: an absolute URL (`http/https`) or a logical key.
  /// - [maxAge]: optional per-call TTL that overrides [_defaultMaxAge].
  ///
  /// Returns the resolved [CachedFile] or throws a domain/infrastructure
  /// exception (e.g., when a logical key is expired and cannot be refreshed).

  Future<CachedFile> call(String urlOrKey, {Duration? maxAge}) {
    _validateInput(urlOrKey);
    final Duration? effectiveTtl = maxAge ?? _defaultMaxAge;
    // Delegate to the repository. It encapsulates refresh/expiry behavior.
    return _repository.get(
      urlOrKey,
      maxAge: {if (effectiveTtl != null) 'maxAge': effectiveTtl}['maxAge'],
    );
  }

  /// Defensive guard for malformed inputs.
  void _validateInput(String urlOrKey) {
    if (urlOrKey.trim().isEmpty) {
      throw ArgumentError.value(urlOrKey, 'urlOrKey', 'must not be empty');
    }
  }
}
