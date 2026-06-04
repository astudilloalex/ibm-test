import 'dart:io';
import 'dart:typed_data';

import 'package:accrue_storage/src/domain/enums/cache_origin.dart';

class CachedFile {
  const CachedFile({
    required this.bytes,
    this.path,
    this.lastModifiedUtc,
    this.origin,
    this.contentType,
    this.etag,
    this.sizeBytes,
  });

  /// Raw bytes (always present).
  final Uint8List bytes;

  /// Optional absolute file path for the cached file on disk.
  final String? path;

  /// Optional last modification timestamp (UTC).
  final DateTime? lastModifiedUtc;

  /// Optional origin hint.
  final CacheOrigin? origin;

  /// Optional content type (e.g., 'application/json', 'image/png').
  final String? contentType;

  /// Optional ETag/http validator.
  final String? etag;

  /// Optional size in bytes (when known without reading [bytes.lengthInBytes]).
  final int? sizeBytes;

  /// Build from raw bytes (kept in memory).
  factory CachedFile.fromBytes(
    Uint8List data, {
    String? contentType,
    String? etag,
    CacheOrigin origin = CacheOrigin.memory,
    DateTime? lastModifiedUtc,
  }) {
    return CachedFile(
      bytes: data,
      lastModifiedUtc: lastModifiedUtc,
      origin: origin,
      contentType: contentType,
      etag: etag,
      sizeBytes: data.lengthInBytes,
    );
  }

  /// Non-destructive clone with selective overrides.
  CachedFile copyWith({
    Uint8List? bytes,
    String? path,
    DateTime? lastModifiedUtc,
    CacheOrigin? origin,
    String? contentType,
    String? etag,
    int? sizeBytes,
  }) {
    return CachedFile(
      bytes: bytes ?? this.bytes,
      path: path ?? this.path,
      lastModifiedUtc: lastModifiedUtc ?? this.lastModifiedUtc,
      origin: origin ?? this.origin,
      contentType: contentType ?? this.contentType,
      etag: etag ?? this.etag,
      sizeBytes: sizeBytes ?? this.sizeBytes,
    );
  }

  /// Persist the current bytes to [targetPath] and return a new instance.
  Future<CachedFile> writeTo(String targetPath) async {
    final f = File(targetPath);
    await f.create(recursive: true);
    await f.writeAsBytes(bytes, flush: true);
    final stat = await f.stat();
    return copyWith(
      path: f.path,
      lastModifiedUtc: stat.modified.toUtc(),
      origin: CacheOrigin.disk,
      sizeBytes: stat.size,
    );
  }

  /// Recreate from metadata map plus provided [bytes].
  factory CachedFile.fromMap(
    Map<String, Object?> map, {
    required Uint8List bytes,
  }) {
    return CachedFile(
      bytes: bytes,
      path: map['path'] as String?,
      lastModifiedUtc: map['lastModifiedUtc'] != null
          ? DateTime.parse(map['lastModifiedUtc'].toString()).toUtc()
          : null,
      origin: (map['origin'] as String?) != null
          ? CacheOrigin.values.firstWhere(
              (e) => e.name == map['origin'],
              orElse: () => CacheOrigin.memory,
            )
          : null,
      contentType: map['contentType'] as String?,
      etag: map['etag'] as String?,
      sizeBytes: (map['sizeBytes'] as int?) ?? bytes.lengthInBytes,
    );
  }

  /// Lightweight metadata map (excludes raw bytes).
  Map<String, Object?> toMap() => {
    'path': path,
    'lastModifiedUtc': lastModifiedUtc?.toIso8601String(),
    'origin': origin?.name,
    'contentType': contentType,
    'etag': etag,
    'sizeBytes': length,
  };

  /// Convenience length.
  int get length => sizeBytes ?? bytes.lengthInBytes;

  /// True when not currently backed by a disk file path.
  bool get isMemoryOnly => path == null;

  /// Build from an existing file on disk. Reads bytes and captures metadata.
  static Future<CachedFile> fromFile(
    File file, {
    CacheOrigin origin = CacheOrigin.disk,
    String? contentType,
    String? etag,
  }) async {
    final FileStat stat = await file.stat();
    final Uint8List data = await file.readAsBytes();
    return CachedFile(
      bytes: Uint8List.fromList(data),
      path: file.path,
      lastModifiedUtc: stat.modified.toUtc(),
      origin: origin,
      contentType: contentType,
      etag: etag,
      sizeBytes: stat.size,
    );
  }

  @override
  String toString() =>
      'CachedFile(len=$length, path=$path, lastModifiedUtc=$lastModifiedUtc, '
      'origin=$origin, contentType=$contentType, etag=$etag)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CachedFile) return false;
    // Metadata equality + byte identity (fast). For deep comparison, use [deepEquals].
    return path == other.path &&
        length == other.length &&
        lastModifiedUtc?.toUtc() == other.lastModifiedUtc?.toUtc() &&
        origin == other.origin &&
        contentType == other.contentType &&
        etag == other.etag &&
        identical(bytes, other.bytes);
  }

  @override
  int get hashCode => Object.hash(
    path,
    length,
    lastModifiedUtc?.toUtc(),
    origin,
    contentType,
    etag,
    identityHashCode(bytes),
  );

  /// Deep byte-by-byte comparison (optional utility).
  bool deepEquals(CachedFile other) {
    if (path != other.path ||
        length != other.length ||
        lastModifiedUtc?.toUtc() != other.lastModifiedUtc?.toUtc() ||
        origin != other.origin ||
        contentType != other.contentType ||
        etag != other.etag) {
      return false;
    }
    final a = bytes;
    final b = other.bytes;
    if (identical(a, b)) return true;
    if (a.lengthInBytes != b.lengthInBytes) return false;
    for (var i = 0; i < a.lengthInBytes; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
