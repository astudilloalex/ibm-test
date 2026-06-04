// lib/src/application/usecases/cache/put_cached_file.dart
//
// Use case: Seed or overwrite a cached file with provided bytes.
// Useful for preloading assets, offline-first flows, or injecting
// server responses that were obtained elsewhere.
// Pure Dart (no Flutter deps).

import 'dart:typed_data';

import 'package:accrue_storage/src/domain/repositories/i_file_cache_repository.dart';

/// Stores a binary blob in the cache under a URL or logical key.
///
/// This use case centralizes validation and future policies such as:
/// - Size limits
/// - Content-type checks (if desired)
/// - Auditing/metrics hooks
class PutCachedFileUsecase {
  /// Cache repository dependency.
  final IFileCacheRepository _repository;

  /// Optional maximum allowed payload size in bytes (defensive constraint).
  final int? _maxBytes;

  /// Creates a new instance of [PutCachedFile].
  ///
  /// - [repo]: the domain repository for cached files.
  /// - [maxBytes]: optional guardrail to prevent oversized writes.
  const PutCachedFileUsecase(this._repository, {int? maxBytes})
    : _maxBytes = maxBytes;

  /// Execute the use case with a generic `List<int>` payload.
  ///
  /// - [keyOrUrl]: a logical cache key or an absolute URL (used as key).
  /// - [bytes]: raw binary content to persist in the cache.
  Future<void> call({
    required String keyOrUrl,
    required List<int> bytes,
  }) async {
    _validateKey(keyOrUrl);
    _validateBytes(bytes);
    await _repository.put(keyOrUrl, bytes);
  }

  /// Convenience helper for `Uint8List` callers.
  Future<void> putUint8({required String keyOrUrl, required Uint8List data}) =>
      call(keyOrUrl: keyOrUrl, bytes: data);

  /// Defensive guard for malformed keys.
  void _validateKey(String keyOrUrl) {
    if (keyOrUrl.trim().isEmpty) {
      throw ArgumentError.value(keyOrUrl, 'keyOrUrl', 'must not be empty');
    }
  }

  /// Defensive guard for empty or oversized payloads.
  void _validateBytes(List<int> bytes) {
    if (bytes.isEmpty) {
      throw ArgumentError.value(bytes, 'bytes', 'must not be empty');
    }
    if (_maxBytes != null && bytes.length > _maxBytes) {
      throw ArgumentError.value(
        bytes.length,
        'bytes.length',
        'exceeds maxBytes=$_maxBytes',
      );
    }
  }
}
