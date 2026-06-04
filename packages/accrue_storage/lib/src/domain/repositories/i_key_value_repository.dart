// lib/src/domain/repositories/key_value_repository.dart
//
// Defines a lightweight key–value storage abstraction for simple,
// non-secure persistent data such as app settings or flags.

/// Abstraction for a repository that manages persistent key–value pairs.
///
/// The data stored here is considered **non-sensitive** and may be backed
/// by `SharedPreferences`, Hive, or another lightweight storage mechanism.
abstract class IKeyValueRepository {
  const IKeyValueRepository();

  /// Reads a value for the given [key].
  ///
  /// Returns `null` if the key is not found.
  Future<String?> read(String key);

  /// Writes or updates a value for the given [key].
  ///
  /// Implementations should persist data synchronously if possible
  /// to guarantee data availability after process restarts.
  Future<void> write(String key, String value);

  /// Deletes the entry associated with the given [key].
  Future<void> remove(String key);

  /// Clears all stored key–value pairs.
  ///
  /// Use carefully as this operation is typically irreversible.
  Future<void> clear();

  /// Retrieves all stored keys for inspection or iteration.
  Future<Iterable<String>> getKeys();
}
