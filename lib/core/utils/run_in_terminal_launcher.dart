import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;

/// Opens Terminal and runs the Flutter web dev server there so it runs with
/// Terminal's permissions (avoids "Operation not permitted" when the app is sandboxed).
class RunInTerminalLauncher {
  RunInTerminalLauncher._();

  /// Tries to open Terminal with a script; if that fails, copies the command
  /// to the clipboard. Returns null on success, or a message to show the user.
  static Future<String?> openTerminalAndRunFlutter(String projectRootPath) async {
    print('[RunInTerminal] openTerminalAndRunFlutter path=$projectRootPath');
    if (!Platform.isMacOS) {
      print('[RunInTerminal] skipped: not macOS');
      return null;
    }

    final flutterPath =
        Platform.environment['FLUTTER_PATH'] ?? 'flutter';
    final dir = Directory(projectRootPath);
    if (!await dir.exists()) {
      print('[RunInTerminal] skipped: path does not exist');
      return null;
    }

    // Escape for bash single-quoted string: ' -> '\''
    String escapeForBash(String s) =>
        s.replaceAll("'", "'\"'\"'");

    final escapedDir = escapeForBash(projectRootPath);
    final escapedFlutter = escapeForBash(flutterPath);
    final String body;
    if (flutterPath.contains('/')) {
      final flutterDir = escapeForBash(p.dirname(flutterPath));
      body = '''
export FLUTTER_PATH='$escapedFlutter'
export PATH='$flutterDir':"\$PATH"
"\$FLUTTER_PATH" run -d web-server --web-port=3000
''';
    } else {
      body = "flutter run -d web-server --web-port=3000\n";
    }
    final scriptContent = '''#!/bin/bash
cd '$escapedDir' || exit 1
$body
echo ""
read -p "Press Enter to close this window..."
''';

    // Build clipboard one-liner (used when sandboxed or when open fails)
    final pathVar = r'$PATH';
    final flutterPathVar = r'$FLUTTER_PATH';
    final oneLiner = flutterPath.contains('/')
        ? 'cd "${projectRootPath.replaceAll('"', '\\"')}" && export FLUTTER_PATH="${flutterPath.replaceAll('"', '\\"')}" && export PATH="${p.dirname(flutterPath)}:$pathVar" && "$flutterPathVar" run -d web-server --web-port=3000'
        : 'cd "${projectRootPath.replaceAll('"', '\\"')}" && flutter run -d web-server --web-port=3000';

    // Try script in project dir + open (fails when app is sandboxed)
    final scriptFile = File(p.join(projectRootPath, 'run_flutter_web.sh'));
    try {
      await scriptFile.writeAsString(scriptContent);
      await scriptFile.setLastModified(DateTime.now());
    } catch (e) {
      print('[RunInTerminal] cannot write to project (sandbox): $e');
      await Clipboard.setData(ClipboardData(text: oneLiner));
      return 'Command copied to clipboard. Open Terminal, paste (Cmd+V), then press Enter to start the server.';
    }

    try {
      await Process.run('chmod', ['+x', scriptFile.path], runInShell: false);
    } catch (_) {}

    final openResult = await Process.run(
      'open',
      ['-a', 'Terminal', scriptFile.path],
      runInShell: false,
    );
    print('[RunInTerminal] open -a Terminal exitCode=${openResult.exitCode}');

    if (openResult.exitCode == 0) return null;

    print('[RunInTerminal] open failed, copied command to clipboard');
    await Clipboard.setData(ClipboardData(text: oneLiner));
    return 'Could not open Terminal. Command copied to clipboard—open Terminal, paste (Cmd+V), and press Enter.';
  }
}
