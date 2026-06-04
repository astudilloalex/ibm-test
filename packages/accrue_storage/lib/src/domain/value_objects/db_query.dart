// lib/src/domain/value_objects/db_query.dart
//
// Defines a value object that encapsulates query parameters
// for local database operations. This abstraction allows the
// domain layer to express queries without depending on any
// specific database engine (SQLite, Hive, Isar, etc.).

import 'package:accrue_storage/src/domain/entities/db_record.dart';

/// Immutable value object that represents a structured query
/// for retrieving or filtering [DbRecord] entities.
///
/// Each [DbQuery] defines a collection, optional filters, sorting,
/// and pagination parameters.
class DbQuery {
  /// Creates a new [DbQuery] object.
  ///
  /// Example:
  /// ```dart
  /// final q = DbQuery(
  ///   collection: 'users',
  ///   filters: {'active': true},
  ///   orderBy: {'createdAtUtc': false},
  ///   limit: 20,
  /// );
  /// ```
  const DbQuery({
    required this.collection,
    this.filters = const {},
    this.orderBy = const {},
    this.limit,
    this.offset,
    this.includeDeleted = false,
  });

  /// Logical collection or table to query.
  final String collection;

  /// Map of equality-based filters (key = field name, value = required value).
  ///
  /// Example: `{ 'userId': '123', 'status': 'active' }`
  final Map<String, dynamic> filters;

  /// Optional ordering instructions.
  ///
  /// Example: `{ 'createdAtUtc': false }` (descending)
  /// or `{ 'name': true }` (ascending)
  final Map<String, bool> orderBy;

  /// Optional result limit.
  final int? limit;

  /// Optional result offset (used for pagination).
  final int? offset;

  /// Optional flag indicating whether to include soft-deleted records.
  final bool includeDeleted;

  /// Returns a copy of this query with selective modifications.
  DbQuery copyWith({
    String? collection,
    Map<String, dynamic>? filters,
    Map<String, bool>? orderBy,
    int? limit,
    int? offset,
    bool? includeDeleted,
  }) {
    return DbQuery(
      collection: collection ?? this.collection,
      filters: filters ?? this.filters,
      orderBy: orderBy ?? this.orderBy,
      limit: limit ?? this.limit,
      offset: offset ?? this.offset,
      includeDeleted: includeDeleted ?? this.includeDeleted,
    );
  }

  /// Checks whether the query has any filters defined.
  bool get hasFilters => filters.isNotEmpty;

  /// Checks whether pagination is active.
  bool get isPaged => limit != null || offset != null;

  /// Converts the query into a plain map (useful for mappers or debugging).
  Map<String, Object?> toMap() => {
    'collection': collection,
    'filters': filters,
    'orderBy': orderBy,
    'limit': limit,
    'offset': offset,
    'includeDeleted': includeDeleted,
  };

  @override
  String toString() =>
      'DbQuery(collection="$collection", filters=$filters, orderBy=$orderBy, '
      'limit=$limit, offset=$offset, includeDeleted=$includeDeleted)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DbQuery &&
        collection == other.collection &&
        _mapEquals(filters, other.filters) &&
        _mapEquals(orderBy, other.orderBy) &&
        limit == other.limit &&
        offset == other.offset &&
        includeDeleted == other.includeDeleted;
  }

  @override
  int get hashCode =>
      Object.hash(collection, filters, orderBy, limit, offset, includeDeleted);
}

/// Helper method for deep map equality.
bool _mapEquals(Map? a, Map? b) {
  if (identical(a, b)) return true;
  if (a == null || b == null || a.length != b.length) return false;
  for (final key in a.keys) {
    if (!b.containsKey(key) || a[key] != b[key]) return false;
  }
  return true;
}
