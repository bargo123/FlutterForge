import 'dart:io';

import 'package:path/path.dart' as p;

class TemplateCopier {
  final String _placeholder = '__PROJECT_NAME__';

  Future<void> _copyDirectory(
    Directory source,
    Directory destination,
  ) async {
    if (!await destination.exists()) {
      await destination.create(recursive: true);
    }

    await for (final entity in source.list(recursive: false)) {
      final newPath =
          p.join(destination.path, p.basename(entity.path));

      if (entity is Directory) {
        await _copyDirectory(entity, Directory(newPath));
      } else if (entity is File) {
        await entity.copy(newPath);
      }
    }
  }

  /// Resolves template_project path when running from Xcode or as built app.
  /// 1) Current directory 2) App bundle Resources 3) Walk up from executable.
  String _getTemplatePath() {
    const dirName = 'template_project';

    // 1. Current directory (e.g. running from project root)
    final fromCurrent = p.join(Directory.current.path, dirName);
    if (Directory(fromCurrent).existsSync()) return fromCurrent;

    // 2. App bundle: .../App.app/Contents/Resources/template_project
    final executable = Platform.resolvedExecutable;
    final appDir = File(executable).parent.path;
    final fromBundle = p.normalize(p.join(appDir, '..', 'Resources', dirName));
    if (Directory(fromBundle).existsSync()) return fromBundle;

    // 3. Walk up from executable (Xcode/DerivedData or build/macos/...)
    Directory dir = Directory(appDir);
    for (var i = 0; i < 10; i++) {
      final candidate = p.join(dir.path, dirName);
      if (Directory(candidate).existsSync()) return candidate;
      final parent = dir.parent;
      if (parent.path == dir.path) break;
      dir = parent;
    }

    throw Exception(
      'template_project not found. Tried: $fromCurrent, $fromBundle, and parents of $appDir. '
      'Clean build in Xcode (Product → Clean Build Folder) then build again so "Copy Template" runs.',
    );
  }

  Future<void> _replaceProjectName(
    Directory root,
    String newName,
  ) async {
    final entities = root.listSync(recursive: true).toList();

    // Rename deepest paths first
    entities.sort(
      (a, b) => b.path.length.compareTo(a.path.length),
    );

    for (final entity in entities) {
      // 1️⃣ Replace content
      if (entity is File) {
        try {
          final content = await entity.readAsString();
          if (content.contains(_placeholder)) {
            await entity.writeAsString(
              content.replaceAll(_placeholder, newName),
            );
          }
        } catch (_) {
          // Ignore binary files
        }
      }

      // 2️⃣ Rename file/folder
      final baseName = p.basename(entity.path);

      if (baseName.contains(_placeholder)) {
        final newBaseName =
            baseName.replaceAll(_placeholder, newName);

        final newPath =
            p.join(p.dirname(entity.path), newBaseName);

        await entity.rename(newPath);
      }
    }
  }

  Future<void> createProject(
    String projectName,
    String projectPath,
  ) async {
    final templatePath = _getTemplatePath();
    final destination =
        Directory(p.join(projectPath, projectName));

    await _copyDirectory(
      Directory(templatePath),
      destination,
    );
    await _replaceProjectName(destination, projectName);
  }
}