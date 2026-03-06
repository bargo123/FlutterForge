import 'dart:io';

import 'architect_executor.dart';
import 'architect_schema.dart';

/// Runs a plan with backup, then [flutter analyze]. Rolls back on analyze failure.
class RollbackManager {
  RollbackManager({
    required this.projectRoot,
    ArchitectExecutor? executor,
  }) : _executor = executor ?? ArchitectExecutor(projectRoot: projectRoot);

  final String projectRoot;
  final ArchitectExecutor _executor;

  /// Backs up files that will be modified or deleted, runs [plan], then
  /// [flutter analyze]. On analyze failure, restores backups and removes
  /// newly created files. Throws on execution or analyze failure after rollback.
  Future<void> executeWithRollback(ArchitectPlan plan) async {
    final backup = <String, String>{};
    final createdPaths = <String>[];

    for (final op in plan.operations) {
      final fullPath = _executor.resolvePath(op.path);
      final file = File(fullPath);
      if (op.type == ArchitectOperationType.createFile) {
        createdPaths.add(fullPath);
      } else if (op.type == ArchitectOperationType.updateFile ||
          op.type == ArchitectOperationType.updatePubspec ||
          op.type == ArchitectOperationType.deleteFile) {
        if (file.existsSync()) {
          backup[fullPath] = file.readAsStringSync();
        } else if (op.type == ArchitectOperationType.updateFile ||
            op.type == ArchitectOperationType.updatePubspec) {
          backup[fullPath] = ''; // mark as "did not exist"
        }
      }
    }

    try {
      _executor.execute(plan);
      final ok = await _runFlutterAnalyze();
      if (!ok) {
        _rollback(backup, createdPaths);
        throw RollbackManagerException(
          'The generated code did not pass flutter analyze, so changes were reverted. '
          'Try asking again or request a smaller change.',
        );
      }
    } catch (e) {
      _rollback(backup, createdPaths);
      rethrow;
    }
  }

  Future<bool> _runFlutterAnalyze() async {
    try {
      final result = await Process.run(
        'flutter',
        ['analyze'],
        workingDirectory: projectRoot,
        runInShell: true,
      );
      return result.exitCode == 0;
    } catch (_) {
      return false;
    }
  }

  void _rollback(Map<String, String> backup, List<String> createdPaths) {
    for (final path in createdPaths) {
      final f = File(path);
      if (f.existsSync()) f.deleteSync();
    }
    for (final entry in backup.entries) {
      final file = File(entry.key);
      if (entry.value.isEmpty) {
        if (file.existsSync()) file.deleteSync();
      } else {
        file.parent.createSync(recursive: true);
        file.writeAsStringSync(entry.value);
      }
    }
  }
}

class RollbackManagerException implements Exception {
  RollbackManagerException(this.message);
  final String message;
  @override
  String toString() => 'RollbackManagerException: $message';
}
