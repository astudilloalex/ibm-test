// lib/src/domain/repositories/secure_repository.dart
//
// Defines a contract for secure key–value storage.
// Intended for storing confidential or sensitive data such as tokens or credentials.

/// Abstraction for a secure repository that manages encrypted key–value pairs.
///
/// Implementations are expected to rely on platform-secure mechanisms,
/// for example:
/// - iOS Keychain
/// - Android Keystore
/// - Windows Credential Locker
/// - macOS Keychain
/// - web Encrypted data
///
/// The repository ensures confidentiality and integrity of stored data.
abstract class ISecureRepository {
  const ISecureRepository();

  /// Reads a secure value by its [key].
  ///
  /// Returns `null` if the key is not found or cannot be decrypted.
  Future<String?> read(String key);

  /// Writes or replaces a secure value for the given [key].
  ///
  /// Implementations should handle encryption and integrity checks internally.
  Future<void> write(String key, String value);

  /// Deletes a secure entry by its [key].
  Future<void> delete(String key);

  /// Removes all secure entries.
  ///
  /// This operation is destructive and should be used only when performing
  /// a full sign-out or environment reset.
  Future<void> clear();

  /// Returns all existing secure keys if supported by the underlying platform.
  Future<Iterable<String>> getKeys();
}
