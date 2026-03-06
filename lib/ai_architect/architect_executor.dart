import 'dart:io';

import 'package:path/path.dart' as p;

import 'architect_schema.dart';

/// Executes a validated [ArchitectPlan] under [projectRoot] with path guards.
/// All paths are resolved relative to [projectRoot]; path traversal is rejected.
class ArchitectExecutor {
  ArchitectExecutor({required this.projectRoot});

  final String projectRoot;

  /// Resolves [relativePath] against [projectRoot] and ensures it stays inside.
  /// Throws [ArchitectExecutorException] if path escapes or is disallowed.
  String resolvePath(String relativePath) {
    final normalized = relativePath.replaceAll(r'\', '/').trim();
    if (normalized.contains('..')) {
      throw ArchitectExecutorException('Path traversal not allowed: $relativePath');
    }
    if (!ArchitectSchema.isPathAllowed(normalized)) {
      throw ArchitectExecutorException('Path not allowed: $relativePath');
    }
    final resolved = p.normalize(p.join(projectRoot, normalized));
    final root = p.normalize(projectRoot);
    if (!p.isWithin(root, resolved) && resolved != root) {
      throw ArchitectExecutorException('Resolved path escapes project: $resolved');
    }
    return resolved;
  }

  /// Executes all operations in [plan]. Throws on first failure.
  void execute(ArchitectPlan plan) {
    for (final op in plan.operations) {
      _executeOne(op);
    }
  }

  void _executeOne(ArchitectOperation op) {
    final fullPath = resolvePath(op.path);
    final file = File(fullPath);

    switch (op.type) {
      case ArchitectOperationType.createFile:
        if (file.existsSync()) {
          throw ArchitectExecutorException('create_file: file already exists: ${op.path}');
        }
        file.parent.createSync(recursive: true);
        file.writeAsStringSync(op.content);
        break;
      case ArchitectOperationType.updateFile:
        file.parent.createSync(recursive: true);
        file.writeAsStringSync(op.content);
        break;
      case ArchitectOperationType.deleteFile:
        if (file.existsSync()) {
          file.deleteSync();
        }
        break;
      case ArchitectOperationType.updatePubspec:
        if (op.path != 'pubspec.yaml') {
          throw ArchitectExecutorException('update_pubspec must target pubspec.yaml: ${op.path}');
        }
        file.parent.createSync(recursive: true);
        file.writeAsStringSync(op.content);
        break;
    }
  }
}

class ArchitectExecutorException implements Exception {
  ArchitectExecutorException(this.message);
  final String message;
  @override
  String toString() => 'ArchitectExecutorException: $message';
}
