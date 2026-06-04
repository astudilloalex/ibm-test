import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';
import 'package:yaml_edit/yaml_edit.dart';

void main() async {
  final currentDir = Directory.current;
  final scriptsDir = Directory(p.join(currentDir.path, 'scripts'));
  final versionsFile = File(p.join(scriptsDir.path, 'versions.json'));

  if (!await versionsFile.exists()) {
    stderr.writeln('Error: versions.json not found at ${versionsFile.path}');
    exit(1);
  }

  // Parse versions.json
  final versionsContent = await versionsFile.readAsString();
  final Map<String, dynamic>? versionsJson =
      jsonDecode(versionsContent) as Map<String, dynamic>?;

  if (versionsJson == null || versionsJson.isEmpty) {
    stderr.writeln('Error: versions.json is empty or invalid.');
    exit(1);
  }

  // Assuming format: {"0.0.1": {"description": "...", "packages": {"accrue_app": "1.0.0+1", ...}}}
  final String versionKey = versionsJson.keys.first;
  final Map<String, dynamic> versionData =
      versionsJson[versionKey] as Map<String, dynamic>;
  final Map<String, dynamic> packagesData =
      versionData['packages'] as Map<String, dynamic>;

  // Identify all pubspec.yaml files
  final pubspecFiles = <File>[];

  // Root pubspec
  final rootPubspec = File(p.join(currentDir.path, 'pubspec.yaml'));
  if (await rootPubspec.exists()) {
    pubspecFiles.add(rootPubspec);
  }

  // Define directories to scan
  final dirsToScan = [
    Directory(p.join(currentDir.path, 'apps')),
    Directory(p.join(currentDir.path, 'packages')),
  ];

  for (final dir in dirsToScan) {
    if (await dir.exists()) {
      await for (final entity in dir.list(recursive: true)) {
        final pathStr = entity.path.replaceAll(r'\', '/');
        if (pathStr.contains('/.')) continue;

        if (entity is File && p.basename(entity.path) == 'pubspec.yaml') {
          pubspecFiles.add(entity);
        }
      }
    }
  }

  for (final file in pubspecFiles) {
    await updatePubspec(file, packagesData);
  }

  stdout.writeln('Sync complete.');
}

Future<void> updatePubspec(
  File file,
  Map<String, dynamic> targetVersions,
) async {
  final content = await file.readAsString();
  final yamlEditor = YamlEditor(content);

  final yamlDoc = loadYamlNode(content);
  if (yamlDoc is! YamlMap) {
    return;
  }

  final String? packageName = yamlDoc['name']?.toString();
  bool modified = false;

  // Update top-level version if this package matches a key in versions.json
  if (packageName != null && targetVersions.containsKey(packageName)) {
    final targetVersion = targetVersions[packageName];
    final currentVersion = yamlDoc['version']?.toString();
    if (currentVersion != targetVersion) {
      if (yamlDoc.containsKey('version')) {
        yamlEditor.update(['version'], targetVersion);
        modified = true;
        stdout.writeln('Updated $packageName version to $targetVersion in ${file.path}');
      }
    }
  }

  // Update dependencies
  final depsKeys = ['dependencies', 'dev_dependencies', 'dependency_overrides'];
  for (final depsKey in depsKeys) {
    if (yamlDoc.containsKey(depsKey)) {
      final depsNode = yamlDoc.nodes[depsKey];
      if (depsNode is YamlMap) {
        for (final entry in depsNode.nodes.entries) {
          final keyNode = entry.key as YamlNode;
          final depName = keyNode.value.toString();
          if (targetVersions.containsKey(depName)) {
            final targetVersion = targetVersions[depName];
            final currentValueNode = entry.value;

            // Only update if current value is a string (e.g. ^1.0.0)
            // We do not touch maps like {git: ..., path: ...}
            if (currentValueNode is YamlScalar &&
                currentValueNode.value is String) {
              final currentStr = currentValueNode.value.toString();
              if (currentStr != targetVersion) {
                yamlEditor.update([depsKey, depName], targetVersion);
                modified = true;
                stdout.writeln(
                  'Updated dependency $depName to $targetVersion in ${file.path}',
                );
              }
            }
          }
        }
      }
    }
  }

  if (modified) {
    await file.writeAsString(yamlEditor.toString());
  }
}
