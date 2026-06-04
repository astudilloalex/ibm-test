// lib/src/infrastructure/adapters/database_adapter.dart
//
// A low-level, engine-agnostic adapter interface to unify interactions
// with local databases (SQLite/Hive/Isar/ObjectBox). Repositories can rely
// on this adapter for CRUD without committing to a specific engine.
//
// Implementations should translate these calls to the engine’s APIs,
// handling schema creation, conflict strategies, and type conversions.

import 'package:accrue_storage/src/domain/entities/db_record.dart';
import 'package:accrue_storage/src/domain/value_objects/db_query.dart';

/// Common abstraction for local database engines.
///
/// This adapter focuses on generic collections/tables, letting higher layers
/// decide naming and structure. It purposely works with `DbRecord` to keep
/// the domain model portable across engines.
abstract class DatabaseAdapter {
  const DatabaseAdapter();

  /// Ensures that a collection (table/box) exists with reasonable defaults.
  ///
  /// Implementations may ignore the call if the engine is schemaless (e.g., Hive box).
  Future<void> ensureCollection(String collection);

  /// Inserts a new record or replaces an existing one (idempotent upsert).
  Future<void> upsert(DbRecord record);

  /// Updates an existing record. If the record is not present, implementations
  /// may either throw or behave like `upsert`, depending on policy.
  Future<void> update(DbRecord record);

  /// Deletes a single record by collection/id.
  Future<void> delete(String collection, String id);

  /// Runs a query returning matching records (possibly empty).
  Future<List<DbRecord>> query(DbQuery query);

  /// Clears all records within a collection.
  Future<void> clearCollection(String collection);

  /// Clears all data across all collections (dangerous).
  Future<void> clearAll();

  /// Closes any underlying resources/handles.
  Future<void> close();
}
