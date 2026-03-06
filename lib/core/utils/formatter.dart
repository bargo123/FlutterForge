extension StringExtension on String {
  String get formattedProjectName {
  final cleaned = trim()
      .toLowerCase()
      .replaceAll(RegExp(r'\s+'), '_')
      .replaceAll(RegExp(r'[^a-z0-9_]'), '');
  return cleaned;
}
}