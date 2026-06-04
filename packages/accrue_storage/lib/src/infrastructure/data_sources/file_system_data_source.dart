// Handles binary file operations on the local filesystem.
// Provides read/write/delete utilities for persistent caches,
// temporary files, and binary data such as images, PDFs, or Lottie animations.

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

/// Data source responsible for managing local binary files on disk.
///
/// This class encapsulates all low-level filesystem logic:
/// - Creates safe cache directories.
/// - Writes and reads raw bytes.
/// - Computes safe absolute paths for cached resources.
/// - Cleans up old or expired files.
///
/// It does NOT perform caching policies or TTL management;
/// that logic belongs in the repository layer.
class FileSystemDataSource {
  const FileSystemDataSource();

  /// Creates (if necessary) and returns the base directory
  /// used to store cached or temporary files.
  Future<Directory> _getBaseDirectory() async {
    if (kIsWeb) return Directory('web_cache/accrue_cache');
    final Directory dir = await getTemporaryDirectory();
    final cacheDir = Directory(join(dir.path, 'accrue_cache'));
    if (!await cacheDir.exists()) await cacheDir.create(recursive: true);
    return cacheDir;
  }

  /// Builds a fully qualified file path for a given [fileName].
  ///
  /// The file name must already be sanitized (no slashes or invalid chars).
  Future<String> resolvePath(String fileName) async {
    final dir = await _getBaseDirectory();
    return join(dir.path, fileName);
  }

  /// Writes [bytes] to disk under the provided [fileName].
  ///
  /// Returns the absolute path of the created file.
  Future<String> writeFile(String fileName, Uint8List bytes) async {
    final path = await resolvePath(fileName);
    final file = File(path);
    await file.create(recursive: true);
    await file.writeAsBytes(bytes, flush: true);
    return path;
  }

  /// Reads the binary content of a file from its [path].
  ///
  /// Throws a [FileSystemException] if the file cannot be read.
  Future<Uint8List> readFile(String path) async {
    final file = File(path);
    if (!await file.exists()) {
      throw FileSystemException('File not found', path);
    }
    return await file.readAsBytes();
  }

  /// Deletes a file from disk if it exists.
  Future<void> deleteFile(String path) async {
    final file = File(path);
    if (await file.exists()) await file.delete();
  }

  /// Deletes all files under the base cache directory.
  Future<void> clearAll() async {
    final dir = await _getBaseDirectory();
    if (await dir.exists()) {
      await dir.delete(recursive: true);
      await dir.create(recursive: true);
    }
  }
}
