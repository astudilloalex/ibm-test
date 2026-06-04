// lib/src/infrastructure/mappers/db_record_mapper.dart
//
// Mapper utilities for translating between persistence rows (SQL/NoSQL)
// and the domain entity `DbRecord`. Uses JSON serialization for `data`
// to remain engine-agnostic and portable across SQLite/Hive/Isar.

import 'dart:convert';

import 'package:accrue_storage/src/domain/entities/db_record.dart';

/// Column names typically used by a SQL table backing `DbRecord`.
class DbRecordColumns {
  const DbRecordColumns._();

  static const String id = 'id';
  static const String collection = 'collection';
  static const String data = 'data'; // JSON string
  static const String createdAt = 'createdAt'; // ISO8601 or epoch millis
  static const String updatedAt = 'updatedAt'; // ISO8601 or epoch millis
  static const String version = 'version';
  static const String isDeleted = 'isDeleted';
  static const String isSynced = 'isSynced';
}

/// Mapper for `DbRecord` <-> persistence map.
///
/// Persisted `data` is a JSON string for better portability across engines.
/// Timestamps are stored as ISO8601 strings by default (easy to debug).
class DbRecordMapper {
  const DbRecordMapper._();

  /// Converts a [DbRecord] into a SQL/NoSQL-friendly map.
  static Map<String, Object?> toMap(DbRecord r) {
    return <String, Object?>{
      DbRecordColumns.id: r.id,
      DbRecordColumns.collection: r.collection,
      DbRecordColumns.data: jsonEncode(r.data),
      DbRecordColumns.createdAt: r.createdAtUtc.toIso8601String(),
      DbRecordColumns.updatedAt: r.updatedAtUtc.toIso8601String(),
      DbRecordColumns.version: r.version,
      DbRecordColumns.isDeleted: r.isDeleted ? 1 : 0,
      DbRecordColumns.isSynced: r.isSynced ? 1 : 0,
    };
  }

  /// Builds a [DbRecord] from a persistence row.
  ///
  /// Accepts both ISO8601 string timestamps or epoch millis as integers.
  static DbRecord fromMap(Map<String, Object?> row) {
    final rawData = row[DbRecordColumns.data];
    final parsedData = rawData is String
        ? (jsonDecode(rawData) as Map<String, dynamic>)
        : (rawData as Map<String, dynamic>? ?? <String, dynamic>{});

    DateTime parseTs(Object? v) {
      if (v == null) return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
      if (v is int) return DateTime.fromMillisecondsSinceEpoch(v, isUtc: true);
      return DateTime.parse(v.toString()).toUtc();
    }

    return DbRecord(
      id: row[DbRecordColumns.id]!.toString(),
      collection: row[DbRecordColumns.collection]!.toString(),
      data: parsedData,
      createdAtUtc: parseTs(row[DbRecordColumns.createdAt]),
      updatedAtUtc: parseTs(row[DbRecordColumns.updatedAt]),
      version: row[DbRecordColumns.version] as int?,
      isDeleted: _asBool(row[DbRecordColumns.isDeleted]),
      isSynced: _asBool(row[DbRecordColumns.isSynced], defaultValue: true),
    );
  }

  static bool _asBool(Object? v, {bool defaultValue = false}) {
    if (v == null) return defaultValue;
    if (v is bool) return v;
    if (v is num) return v != 0;
    final s = v.toString().toLowerCase();
    return s == 'true' || s == '1' || s == 'yes';
  }
}
