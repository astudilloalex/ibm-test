// lib/src/domain/value_objects/cache_key.dart
//
// Defines a value object representing a normalized cache key.
// Used to uniquely identify cached files or resources regardless
// of their original URL or naming conventions.

import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Immutable value object representing a normalized cache key.
///
/// The key is derived from an input string (such as a URL or logical identifier)
/// and optionally hashed to ensure file-system safety and consistency across platforms.
class CacheKey {
  /// Creates a [CacheKey] from any string input.
  ///
  /// If [hash] is `true`, the key will be SHA-1 hashed to ensure a safe
  /// and deterministic representation. This avoids issues with long or
  /// invalid filenames on certain file systems.
  factory CacheKey(String input, {bool hash = true}) {
    final trimmed = input.trim();
    if (hash) {
      final digest = sha1.convert(utf8.encode(trimmed));
      return CacheKey._(trimmed, digest.toString());
    } else {
      final safe = trimmed.replaceAll(RegExp(r'[^a-zA-Z0-9_\-\.]'), '_');
      return CacheKey._(trimmed, safe);
    }
  }

  const CacheKey._(this.original, this.normalized);

  /// The original identifier (usually a URL or logical name).
  final String original;

  /// The normalized, hashed key safe for use in file names or databases.
  final String normalized;

  /// Returns the key used for caching (always normalized).
  String get value => normalized;

  /// Returns a new [CacheKey] with SHA-1 hashing applied.
  CacheKey hashed() => CacheKey(original);

  /// Returns a non-hashed, sanitized representation (use only when safe).
  CacheKey plain() => CacheKey(original, hash: false);

  /// Compares equality based on the normalized value.
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CacheKey && other.normalized == normalized);

  @override
  int get hashCode => normalized.hashCode;

  @override
  String toString() => 'CacheKey(normalized="$normalized")';
}
