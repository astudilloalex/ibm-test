// lib/src/domain/repositories/database_repository.dart
//
// Defines a generic abstraction for local database operations.
// The goal is to unify access to different engines (SQLite, Hive, Isar, ObjectBox, etc.)
// under a single contract, while keeping the domain layer independent of implementation details.

import 'package:accrue_storage/src/domain/entities/db_record.dart';
import 'package:accrue_storage/src/domain/value_objects/db_query.dart';

/// Abstraction for a local database repository.
///
/// This interface exposes CRUD-style operations to manage structured data.
/// Each implementation (e.g., SQLite, Hive, Isar) will adapt the logic
/// to its specific engine while respecting this contract.
abstract class IDatabaseRepository {
  const IDatabaseRepository();

  /// Inserts a new [record] into the local database.
  ///
  /// Implementations should automatically handle conflict strategies
  /// such as `REPLACE` or `IGNORE`, depending on the underlying engine.
  Future<void> insert(DbRecord record);

  /// Updates an existing [record].
  ///
  /// The operation should preserve immutable fields like creation timestamps.
  Future<void> update(DbRecord record);

  /// Deletes a record by its [id] and [collection].
  ///
  /// If the implementation supports soft deletes, it may simply
  /// mark the record as deleted instead of removing it permanently.
  Future<void> delete(String collection, String id);

  /// Queries the database according to the provided [query].
  ///
  /// Returns a list of matching records, possibly empty.
  Future<List<DbRecord>> query(DbQuery query);

  /// Removes all records from the specified [collection].
  ///
  /// Useful for clearing user-specific data on logout or context switch.
  Future<void> clearCollection(String collection);

  /// Deletes all data across all collections (dangerous operation).
  Future<void> clearAll();
}
