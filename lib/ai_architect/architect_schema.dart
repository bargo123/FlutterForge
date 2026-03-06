/// Valid operation types for the AI Project Architect.
enum ArchitectOperationType {
  createFile,
  updateFile,
  deleteFile,
  updatePubspec,
}

/// A single file operation from the architect response.
class ArchitectOperation {
  const ArchitectOperation({
    required this.type,
    required this.path,
    required this.content,
  });

  final ArchitectOperationType type;
  final String path;
  final String content;

}

/// Validated plan containing only allowed, path-safe operations.
class ArchitectPlan {
  const ArchitectPlan(this.operations);

  final List<ArchitectOperation> operations;
}

/// Allowed path prefixes and exact paths. No path traversal (../) permitted.
class ArchitectSchema {
  ArchitectSchema._();

  static const List<String> allowedPathPrefixes = [
    'lib/',
    'lib/screens/',
    'lib/widgets/',
    'lib/features/',
    'lib/core/',
  ];

  static const List<String> allowedExactPaths = [
    'lib/routes.dart',
    'pubspec.yaml',
  ];

  static const List<String> allowedOperationTypes = [
    'create_file',
    'update_file',
    'delete_file',
    'update_pubspec',
  ];

  /// Returns true if [path] is allowed (no traversal, matches allowed set).
  static bool isPathAllowed(String path) {
    final normalized = path.replaceAll(r'\', '/').trim();
    if (normalized.contains('..')) return false;
    if (allowedExactPaths.contains(normalized)) return true;
    for (final prefix in allowedPathPrefixes) {
      if (normalized.startsWith(prefix)) return true;
    }
    return false;
  }

  /// Parses and validates the raw JSON from [AIService.request].
  /// Throws [ArchitectSchemaException] if schema is invalid or paths disallowed.
  static ArchitectPlan parseAndValidate(Map<String, dynamic> json) {
    final operationsRaw = json['operations'];
    if (operationsRaw == null) {
      return const ArchitectPlan([]);
    }
    if (operationsRaw is! List) {
      throw ArchitectSchemaException('"operations" must be an array');
    }

    final operations = <ArchitectOperation>[];
    for (var i = 0; i < operationsRaw.length; i++) {
      final item = operationsRaw[i];
      if (item is! Map<String, dynamic>) {
        throw ArchitectSchemaException(
          'operations[$i] must be an object',
        );
      }
      operations.add(_parseOperation(item, i));
    }
    return ArchitectPlan(operations);
  }

  static ArchitectOperation _parseOperation(
    Map<String, dynamic> map,
    int index,
  ) {
    final typeRaw = map['type'];
    if (typeRaw == null || typeRaw is! String) {
      throw ArchitectSchemaException(
        'operations[$index] must have string "type"',
      );
    }
    final type = _typeFromString(typeRaw);

    final pathRaw = map['path'];
    if (pathRaw == null || pathRaw is! String) {
      throw ArchitectSchemaException(
        'operations[$index] must have string "path"',
      );
    }
    final path = pathRaw.replaceAll(r'\', '/').trim();
    if (path.contains('..')) {
      throw ArchitectSchemaException(
        'operations[$index]: path traversal not allowed: "$path"',
      );
    }
    if (!isPathAllowed(path)) {
      throw ArchitectSchemaException(
        'operations[$index]: path not allowed: "$path"',
      );
    }

    final contentRaw = map['content'];
    final content = contentRaw == null
        ? ''
        : (contentRaw is String ? contentRaw : contentRaw.toString());

    return ArchitectOperation(type: type, path: path, content: content);
  }

  static ArchitectOperationType _typeFromString(String value) {
    switch (value) {
      case 'create_file':
        return ArchitectOperationType.createFile;
      case 'update_file':
        return ArchitectOperationType.updateFile;
      case 'delete_file':
        return ArchitectOperationType.deleteFile;
      case 'update_pubspec':
        return ArchitectOperationType.updatePubspec;
      default:
        throw ArchitectSchemaException('Invalid operation type: "$value"');
    }
  }
}

class ArchitectSchemaException implements Exception {
  ArchitectSchemaException(this.message);
  final String message;
  @override
  String toString() => 'ArchitectSchemaException: $message';
}
