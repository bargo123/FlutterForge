import 'dart:io';

/// Launches the system privacy settings so the user can grant Full Disk Access.
/// Cannot grant access programmatically; only opens the settings pane.
class PrivacySettingsLauncher {
  PrivacySettingsLauncher._();

  /// Opens macOS System Settings to the Full Disk Access (Privacy & Security) pane.
  /// No-op on non-macOS. The user must add this app (or Terminal) and enable the toggle.
  static Future<void> openFullDiskAccessSettings() async {
    print('[PrivacySettings] openFullDiskAccessSettings');
    if (!Platform.isMacOS) return;

    const url =
        'x-apple.systempreferences:com.apple.preference.security?Privacy_AllFiles';
    try {
      final result = await Process.run('open', [url], runInShell: false);
      print('[PrivacySettings] open exitCode=${result.exitCode}');
    } catch (e) {
      print('[PrivacySettings] open failed: $e');
      try {
        await Process.run('/usr/bin/open', [url], runInShell: false);
        print('[PrivacySettings] /usr/bin/open succeeded');
      } catch (_) {}
    }
  }
}
