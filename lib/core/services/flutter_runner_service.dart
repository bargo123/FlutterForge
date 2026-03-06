import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Runs a Flutter web project via CLI and exposes logs and hot reload.
class FlutterRunnerService {
  Process? _process;
  final StreamController<String> _logsController =
      StreamController<String>.broadcast();

  Stream<String> get logsStream => _logsController.stream;

  bool get isRunning => _process != null;

  /// Starts the Flutter web dev server on port 3000.
  /// [projectRootPath] must be the full path to the Flutter project directory.
  /// Does nothing if already running; call [stop] first to restart.
  ///
  /// On macOS, if you see "Operation not permitted", run this app from
  /// Terminal (with Terminal in Full Disk Access) and set FLUTTER_PATH to
  /// your Flutter binary, e.g. export FLUTTER_PATH="$HOME/fvm/default/bin/flutter"
  Future<void> startWebProject(String projectRootPath) async {
    print('[FlutterRunner] startWebProject called path=$projectRootPath');
    if (_process != null) {
      print('[FlutterRunner] startWebProject skipped: already running');
      return;
    }

    final projectDir = Directory(projectRootPath);
    if (!await projectDir.exists()) {
      print('[FlutterRunner] startWebProject failed: path does not exist');
      throw FlutterRunnerException('Project path does not exist: $projectRootPath');
    }

    await _releasePort3000();

    final flutterPath = Platform.environment['FLUTTER_PATH'] ?? 'flutter';
    final runInShell = !flutterPath.contains('/');
    print('[FlutterRunner] starting process flutterPath=$flutterPath runInShell=$runInShell');

    try {
      _process = await Process.start(
        flutterPath,
        ['run', '-d', 'web-server', '--web-port=3000'],
        workingDirectory: projectRootPath,
        runInShell: runInShell,
      );

      print('[FlutterRunner] Process.start succeeded, attaching stdout/stderr');
      _process!.stdout
          .transform(SystemEncoding().decoder)
          .transform(const LineSplitter())
          .listen(
            (line) {
              _logsController.add(line);
            },
            onError: (e) => _logsController.add('[stdout error] $e'),
            cancelOnError: false,
          );

      _process!.stderr
          .transform(SystemEncoding().decoder)
          .transform(const LineSplitter())
          .listen(
            (line) {
              _logsController.add(line);
              if (line.contains('Operation not permitted')) {
                print('[FlutterRunner] stderr: Operation not permitted - $line');
                _logsController.add(
                  '\n→ Use "Run in Terminal" in the preview panel, then paste the command in Terminal.',
                );
              }
            },
            onError: (e) => _logsController.add('[stderr error] $e'),
            cancelOnError: false,
          );

      _process!.exitCode.then((code) {
        print('[FlutterRunner] process exited with code=$code');
        _process = null;
      });
    } on ProcessException catch (e) {
      print('[FlutterRunner] ProcessException: ${e.message}');
      _process = null;
      if (e.message.contains('Operation not permitted') ||
          e.message.contains('permitted')) {
        throw FlutterRunnerException(
          'macOS blocked running Flutter from this app (even with Full Disk Access). '
          'Use the "Run in Terminal" button below—it copies a command to the clipboard. '
          'Paste it in Terminal (Cmd+V), press Enter, then reload the preview when the server is ready.',
        );
      }
      if (e.executable == 'flutter' || e.executable.contains('flutter')) {
        throw FlutterRunnerException(
          'Flutter CLI not found. Set FLUTTER_PATH or ensure Flutter is on PATH.',
        );
      }
      rethrow;
    } catch (e, st) {
      print('[FlutterRunner] startWebProject catch: $e\n$st');
      _process = null;
      rethrow;
    }
  }

  /// Kills any process listening on port 3000 so the next run can bind.
  Future<void> _releasePort3000() async {
    if (!Platform.isMacOS && !Platform.isLinux) return;
    try {
      final result = await Process.run('lsof', ['-ti:3000'], runInShell: false);
      final out = result.stdout;
      final stdout = (out is String ? out : out is List<int> ? String.fromCharCodes(out) : '').trim();
      if (result.exitCode == 0 && stdout.isNotEmpty) {
        final pids = stdout.split(RegExp(r'\s+'));
        for (final pid in pids) {
          if (pid.isEmpty) continue;
          try {
            await Process.run('kill', ['-9', pid], runInShell: false);
            print('[FlutterRunner] killed process $pid on port 3000');
          } catch (_) {}
        }
      }
    } catch (_) {}
  }

  /// Sends hot reload command to the running process.
  void hotReload() {
    print('[FlutterRunner] hotReload called isRunning=$isRunning');
    if (_process == null) return;
    _process!.stdin.writeln('r');
    print('[FlutterRunner] hotReload sent "r"');
  }

  /// Stops the Flutter process. Safe to call when not running.
  Future<void> stop() async {
    print('[FlutterRunner] stop called isRunning=$isRunning');
    final process = _process;
    if (process == null) return;

    _process = null;
    process.kill(ProcessSignal.sigterm);
    print('[FlutterRunner] sent SIGTERM');

    try {
      await process.exitCode.timeout(
        const Duration(seconds: 5),
        onTimeout: () {
          process.kill(ProcessSignal.sigkill);
          return process.exitCode;
        },
      );
    } catch (_) {
      print('[FlutterRunner] stop timeout/catch');
    }
  }

  void dispose() {
    print('[FlutterRunner] dispose');
    _logsController.close();
  }
}

class FlutterRunnerException implements Exception {
  FlutterRunnerException(this.message);
  final String message;
  @override
  String toString() => 'FlutterRunnerException: $message';
}
