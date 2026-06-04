import 'dart:convert';

/// Represents a generic data record stored in a local database.
///
/// It can wrap any structured data (as Map&lt;String, dynamic&gt;),
/// and includes common metadata like `id`, timestamps, and optional versioning.
///
/// Each repository implementation (SQLite, Hive, Isar, etc.) will map this
/// entity to its specific persistence model.
class DbRecord {
  const DbRecord({
    required this.id,
    required this.collection,
    required this.data,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.version,
    this.isDeleted = false,
    this.isSynced = true,
  });

  /// Primary identifier (string or integer normalized to String).
  final String id;

  /// Logical collection/table name.
  final String collection;

  /// Arbitrary JSON-like payload (key-value data).
  final Map<String, dynamic> data;

  /// UTC creation timestamp.
  final DateTime createdAtUtc;

  /// UTC last update timestamp.
  final DateTime updatedAtUtc;

  /// Optional version number for optimistic locking or migrations.
  final int? version;

  /// Optional flag to indicate if record is marked as deleted (soft delete).
  final bool isDeleted;

  /// Optional sync flag for offline-first architectures.
  final bool isSynced;

  /// Factory for new records (auto-populates timestamps and default flags).
  factory DbRecord.create({
    required String id,
    required String collection,
    required Map<String, dynamic> data,
    int? version,
  }) {
    final now = DateTime.now().toUtc();
    return DbRecord(
      id: id,
      collection: collection,
      data: data,
      version: version,
      createdAtUtc: now,
      updatedAtUtc: now,
    );
  }

  /// Creates a copy with optional overrides.
  DbRecord copyWith({
    String? id,
    String? collection,
    Map<String, dynamic>? data,
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
    int? version,
    bool? isDeleted,
    bool? isSynced,
  }) {
    return DbRecord(
      id: id ?? this.id,
      collection: collection ?? this.collection,
      data: data ?? this.data,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      version: version ?? this.version,
      isDeleted: isDeleted ?? this.isDeleted,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  /// Converts the record into a plain map for serialization.
  Map<String, Object?> toMap() => {
    'id': id,
    'collection': collection,
    'data': jsonEncode(data),
    'createdAtUtc': createdAtUtc.toIso8601String(),
    'updatedAtUtc': updatedAtUtc.toIso8601String(),
    'version': version,
    'isDeleted': isDeleted,
    'isSynced': isSynced,
  };

  /// Reconstructs a [DbRecord] from a map (from database or JSON).
  factory DbRecord.fromMap(Map<String, Object?> map) {
    final rawData = map['data'];
    final parsedData = rawData is String
        ? jsonDecode(rawData) as Map<String, dynamic>
        : (rawData as Map<String, dynamic>? ?? {});

    return DbRecord(
      id: map['id']?.toString() ?? '',
      collection: map['collection']?.toString() ?? '',
      data: parsedData,
      createdAtUtc: DateTime.parse(map['createdAtUtc'].toString()).toUtc(),
      updatedAtUtc: DateTime.parse(map['updatedAtUtc'].toString()).toUtc(),
      version: map['version'] as int?,
      isDeleted: (map['isDeleted'] as bool?) ?? false,
      isSynced: (map['isSynced'] as bool?) ?? true,
    );
  }

  /// Deep equality based on id and content.
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DbRecord &&
        id == other.id &&
        collection == other.collection &&
        _mapEquals(data, other.data) &&
        isDeleted == other.isDeleted &&
        isSynced == other.isSynced &&
        version == other.version;
  }

  @override
  int get hashCode => Object.hash(
    id,
    collection,
    jsonEncode(data),
    version,
    isDeleted,
    isSynced,
  );

  @override
  String toString() =>
      'DbRecord(id=$id, collection=$collection, version=$version, '
      'isDeleted=$isDeleted, isSynced=$isSynced)';
}

/// Helper to deeply compare two maps.
bool _mapEquals(Map<String, dynamic>? a, Map<String, dynamic>? b) {
  if (identical(a, b)) return true;
  if (a == null || b == null || a.length != b.length) return false;
  for (final key in a.keys) {
    if (!b.containsKey(key) || a[key] != b[key]) return false;
  }
  return true;
}
