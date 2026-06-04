// lib/src/infrastructure/mappers/cached_file_mapper.dart
//
// Mapper utilities for converting between persistence rows (DB/JSON)
// and the domain entity `CachedFile`. This mapper purposely ignores
// raw bytes when producing metadata maps to avoid accidental large copies.

import 'dart:typed_data';

import 'package:accrue_storage/src/domain/entities/cached_file.dart';
import 'package:accrue_storage/src/domain/enums/cache_origin.dart';

/// Column names typically used by a SQL table for cached files metadata.
///
/// Feel free to adjust to match your actual schema.
class CachedFileColumns {
  const CachedFileColumns();

  static const String key = 'key';
  static const String url = 'url';
  static const String path = 'path';
  static const String etag = 'etag';
  static const String lastModified = 'lastModified'; // epoch millis
  static const String ttlSeconds = 'ttlSeconds';
  static const String sizeBytes = 'sizeBytes';
  static const String createdAt = 'createdAt'; // epoch millis
  static const String updatedAt = 'updatedAt'; // epoch millis
}

/// Mapper for `CachedFile` <-> persistence metadata maps.
///
/// Notes:
/// - `toMetadataMap` excludes raw bytes by design.
/// - `fromRowAndBytes` builds a full `CachedFile` using an existing metadata
///   row and provided `bytes` obtained separately (e.g., from filesystem).
class CachedFileMapper {
  const CachedFileMapper._();

  /// Converts a [CachedFile] into a persistence-friendly metadata map
  /// (no raw bytes included).
  static Map<String, Object?> toMetadataMap({
    required String keyOrUrl,
    required CachedFile file,
    int? ttlSeconds,
    int? createdAtEpochMs,
    int? updatedAtEpochMs,
  }) {
    return <String, Object?>{
      CachedFileColumns.key: keyOrUrl,
      CachedFileColumns.url: keyOrUrl.startsWith('http') ? keyOrUrl : null,
      CachedFileColumns.path: file.path,
      CachedFileColumns.etag: file.etag,
      CachedFileColumns.lastModified:
          file.lastModifiedUtc?.millisecondsSinceEpoch,
      CachedFileColumns.ttlSeconds: ttlSeconds,
      CachedFileColumns.sizeBytes: file.sizeBytes ?? file.bytes.lengthInBytes,
      CachedFileColumns.createdAt: createdAtEpochMs,
      CachedFileColumns.updatedAt: updatedAtEpochMs,
    };
  }

  /// Builds a [CachedFile] from a DB row (metadata) and in-memory [bytes].
  ///
  /// The row must contain (at least) `path` and optionally timestamps.
  static CachedFile fromRowAndBytes(
    Map<String, Object?> row, {
    required Uint8List bytes,
  }) {
    final lastModEpoch = row[CachedFileColumns.lastModified] as int?;
    return CachedFile(
      bytes: bytes,
      path: row[CachedFileColumns.path] as String?,
      lastModifiedUtc: lastModEpoch != null
          ? DateTime.fromMillisecondsSinceEpoch(lastModEpoch).toUtc()
          : null,
      origin: CacheOrigin.disk,
      etag: row[CachedFileColumns.etag] as String?,
      sizeBytes:
          (row[CachedFileColumns.sizeBytes] as int?) ?? bytes.lengthInBytes,
    );
  }
}
