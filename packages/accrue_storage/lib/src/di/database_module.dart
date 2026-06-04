// Composition root for local database engines (SQLite/Hive/Isar/ObjectBox).
// This module does NOT impose a specific engine. Instead, you inject a
// DatabaseAdapter implementation and retrieve it from here.
//
// Example usage:
//   DatabaseModule.initWithAdapter(SqliteDatabaseAdapter(...));
//   final db = DatabaseModule.provideDatabaseAdapter;
//
// You can swap engines at runtime (e.g., test vs prod) by re-initializing.

import 'package:accrue_storage/src/infrastructure/adapters/database_adapter.dart';

/// DatabaseModule owns the lifecycle and exposure of a [DatabaseAdapter].
class DatabaseModule {
  DatabaseModule._();

  static DatabaseAdapter? _adapter;

  /// Initializes the module with a concrete [DatabaseAdapter].
  ///
  /// Calling this again replaces the current adapter (use with care).
  static set adapter(DatabaseAdapter adapter) {
    _adapter = adapter;
  }

  /// Getter
  static DatabaseAdapter get adapter {
    final a = _adapter;
    if (a == null) {
      throw StateError(
        'DatabaseModule is not initialized. '
        'Call DatabaseModule.adapter = <DatabaseAdapter>(...) during app bootstrap.',
      );
    }
    return a;
  }

  /// Returns the configured [DatabaseAdapter].
  ///
  /// Throws StateError if not initialized.
  static DatabaseAdapter get provideDatabaseAdapter {
    final a = _adapter;
    if (a == null) {
      throw StateError(
        'DatabaseModule is not initialized. '
        'Call DatabaseModule.initWithAdapter(...) during app bootstrap.',
      );
    }
    return a;
  }

  /// Closes underlying resources and clears the adapter.
  static Future<void> dispose() async {
    if (_adapter != null) {
      await _adapter!.close();
      _adapter = null;
    }
  }
}
