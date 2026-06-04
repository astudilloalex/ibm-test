// lib/src/infrastructure/mappers/kv_pair_mapper.dart
//
// Mapper utilities for converting `KvPair` to/from persistence maps.
// Intended for engines that need explicit fields beyond raw key/value
// (e.g., custom SQLite table), while still being compatible with
// SharedPreferences or simple stores that only require key->string.

import 'package:accrue_storage/src/domain/entities/kv_pair.dart';

/// Column names typically used by a SQL table backing key–value pairs.
class KvPairColumns {
  static const String key = 'key';
  static const String namespace = 'namespace';
  static const String value = 'value';
  static const String contentType = 'contentType';
  static const String secure = 'secure';
  static const String createdAt = 'createdAt'; // ISO8601
  static const String updatedAt = 'updatedAt'; // ISO8601
}

/// Mapper for `KvPair` <-> persistence map.
///
/// Timestamps are stored as ISO8601 strings for readability.
/// The `secure` flag is stored as integer `0/1` for SQL friendliness.
class KvPairMapper {
  const KvPairMapper._();

  static Map<String, Object?> toMap(KvPair pair) => <String, Object?>{
    KvPairColumns.key: pair.key,
    KvPairColumns.namespace: pair.namespace,
    KvPairColumns.value: pair.value,
    KvPairColumns.contentType: pair.contentType,
    KvPairColumns.secure: pair.secure ? 1 : 0,
    KvPairColumns.createdAt: pair.createdAtUtc.toIso8601String(),
    KvPairColumns.updatedAt: pair.updatedAtUtc.toIso8601String(),
  };

  static KvPair fromMap(Map<String, Object?> row) {
    final created = row[KvPairColumns.createdAt];
    final updated = row[KvPairColumns.updatedAt];
    return KvPair(
      key: (row[KvPairColumns.key]! as String).trim(),
      value: row[KvPairColumns.value]! as String,
      namespace: _normalize(row[KvPairColumns.namespace] as String?),
      contentType: row[KvPairColumns.contentType] as String?,
      secure: _asBool(row[KvPairColumns.secure]),
      createdAtUtc: created is String
          ? DateTime.parse(created).toUtc()
          : (created! as DateTime).toUtc(),
      updatedAtUtc: updated is String
          ? DateTime.parse(updated).toUtc()
          : (updated! as DateTime).toUtc(),
    );
  }

  static bool _asBool(Object? v) {
    if (v == null) return false;
    if (v is bool) return v;
    if (v is num) return v != 0;
    final s = v.toString().toLowerCase();
    return s == 'true' || s == '1' || s == 'yes';
  }

  static String? _normalize(String? s) {
    if (s == null) return null;
    final t = s.trim();
    return t.isEmpty ? null : t;
  }
}
