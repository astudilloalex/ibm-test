// Provides a lightweight wrapper around SharedPreferences.
// Intended for non-sensitive configuration or user preferences.

import 'package:shared_preferences/shared_preferences.dart';

/// Wrapper around [SharedPreferences] providing async-safe operations.
///
/// This data source abstracts low-level API calls and ensures
/// a consistent asynchronous interface for repository implementations.
class SharedPrefsDataSource {
  const SharedPrefsDataSource();

  /// Reads a string value from preferences by [key].
  Future<String?> read(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  /// Writes or updates a string [value] for the given [key].
  Future<void> write(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  /// Removes a preference entry by [key].
  Future<void> remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  /// Clears all stored preferences (use with caution).
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  /// Returns all defined keys.
  Future<Set<String>> getKeys() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getKeys();
  }
}
