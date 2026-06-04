// Provides a secure storage abstraction using flutter_secure_storage.
// Intended for storing credentials, tokens, and other sensitive data.

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Data source wrapping [FlutterSecureStorage].
///
/// This abstraction hides platform differences and unifies secure access
/// across Android, iOS, macOS, and Windows environments.
class SecureStorageDataSource {
  /// Creates a new secure storage data source.
  ///
  /// You may pass a custom [FlutterSecureStorage] instance for testing.
  const SecureStorageDataSource({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  /// Reads a secure value by [key].
  Future<String?> read(String key) => _storage.read(key: key);

  /// Writes or replaces a secure value.
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  /// Deletes a secure value by [key].
  Future<void> delete(String key) => _storage.delete(key: key);

  /// Clears all secure data.
  Future<void> clear() => _storage.deleteAll();

  /// Retrieves all existing secure keys.
  Future<Iterable<String>> getKeys() => _storage.readAll().then((m) => m.keys);
}
