import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

/// Starts and stops the bundled Ollama server so the app can use AI without
/// the user installing Ollama. Uses a binary in the app bundle, or falls back
/// to `ollama` on PATH.
class OllamaRunnerService {
  Process? _process;
  static const int _port = 11434;
  static const String _host = '127.0.0.1';

  bool get isRunning => _process != null;

  /// Path to the ollama binary: app bundle Resources, or null if not found.
  String? get _bundledOllamaPath {
    try {
      final exe = Platform.resolvedExecutable;
      final dir = File(exe).parent;
      if (Platform.isMacOS) {
        final pth = p.normalize(p.join(dir.path, '..', 'Resources', 'ollama'));
        if (File(pth).existsSync()) return pth;
      }
      if (Platform.isWindows) {
        final pth = p.normalize(p.join(dir.path, 'ollama.exe'));
        if (File(pth).existsSync()) return pth;
      }
      if (Platform.isLinux) {
        final pth = p.normalize(p.join(dir.path, 'ollama'));
        if (File(pth).existsSync()) return pth;
      }
    } catch (_) {}
    return null;
  }

  /// Resolves the ollama executable: bundled first, then "ollama" on PATH.
  String _resolveOllama() {
    final bundled = _bundledOllamaPath;
    if (bundled != null) return bundled;
    return 'ollama';
  }

  /// Starts the Ollama server (bundled or PATH). Idempotent.
  /// Returns when the server is ready or throws [OllamaRunnerException].
  Future<void> start() async {
    if (_process != null) return;

    final executable = _resolveOllama();
    final runInShell = executable == 'ollama';
    final stderrBuffer = StringBuffer();

    try {
      _process = await Process.start(
        executable,
        ['serve'],
        environment: {
          ...Platform.environment,
          'OLLAMA_HOST': '$_host:$_port',
        },
        runInShell: runInShell,
      );
      _process!.stdout.listen((_) {});
      _process!.stderr.listen((data) {
        stderrBuffer.writeln(String.fromCharCodes(data).trim());
      });

      await _waitForReady(stderrBuffer);
    } catch (e) {
      _process?.kill();
      _process = null;
      throw OllamaRunnerException('Failed to start Ollama: $e');
    }
  }

  /// Wait up to ~60s for the server to respond.
  Future<void> _waitForReady(StringBuffer stderrBuffer) async {
    final uri = Uri.parse('http://$_host:$_port/api/tags');
    const attempts = 120;
    const interval = Duration(milliseconds: 500);

    for (var i = 0; i < attempts; i++) {
      await Future<void>.delayed(interval);

      try {
        final r = await http.get(uri).timeout(
          const Duration(seconds: 2),
          onTimeout: () => throw TimeoutException('timeout'),
        );
        if (r.statusCode == 200) return;
      } catch (_) {}
    }

    _process?.kill();
    _process = null;
    final err = stderrBuffer.toString().trim();
    final isCommandNotFound = err.toLowerCase().contains('command not found') ||
        err.toLowerCase().contains('not found');
    if (isCommandNotFound) {
      throw OllamaRunnerException(
        'The built-in Ollama binary was not found in this app, and "ollama" is not installed on your system. '
        'To bundle Ollama with the app: run "scripts/bundle_ollama_macos.sh" in the project root, then rebuild the macOS app. '
        'Alternatively, install Ollama from ollama.com.',
      );
    }
    throw OllamaRunnerException(
      'Ollama did not become ready in time (waited ~${attempts * 500 ~/ 1000}s). '
      '${err.isNotEmpty ? "Output: $err" : "Run scripts/bundle_ollama_macos.sh and rebuild, or install Ollama from ollama.com."}',
    );
  }

  /// Stops the Ollama server if running.
  Future<void> stop() async {
    final proc = _process;
    if (proc == null) return;
    _process = null;
    proc.kill();
    try {
      await proc.exitCode.timeout(const Duration(seconds: 3));
    } catch (_) {}
  }

  /// Ensures a model is available (e.g. deepseek-coder). Runs `ollama pull`.
  /// No-op if [start] was not called or process is not running.
  Future<void> ensureModel(String modelName) async {
    if (_process == null) return;
    final executable = _resolveOllama();
    final runInShell = executable == 'ollama';
    try {
      final p = await Process.run(
        executable,
        ['pull', modelName],
        runInShell: runInShell,
        environment: {
          ...Platform.environment,
          'OLLAMA_HOST': '$_host:$_port',
        },
      );
      if (p.exitCode != 0) {
        throw OllamaRunnerException('ollama pull $modelName failed: ${p.stderr}');
      }
    } catch (e) {
      if (e is OllamaRunnerException) rethrow;
      throw OllamaRunnerException('Failed to pull model: $e');
    }
  }
}

class OllamaRunnerException implements Exception {
  OllamaRunnerException(this.message);
  final String message;
  @override
  String toString() => 'OllamaRunnerException: $message';
}
