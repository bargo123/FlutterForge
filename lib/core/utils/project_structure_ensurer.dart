import 'dart:io';

import 'package:path/path.dart' as p;

/// Ensures a Flutter project has the expected lib structure. Creates missing
/// files and the screens directory only when they do not exist.
class ProjectStructureEnsurer {
  ProjectStructureEnsurer._();

  static const String _mainDart = r'''
import 'package:flutter/material.dart';
import 'app.dart';

void main() {
  runApp(const App());
}
''';

  static const String _appDart = r'''
import 'package:flutter/material.dart';
import 'routes.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App',
      initialRoute: Routes.home,
      onGenerateRoute: Routes.generate,
    );
  }
}
''';

  static const String _routesDart = r'''
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

class Routes {
  static const String home = '/';

  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      default:
        return null;
    }
  }
}
''';

  static const String _homeScreenDart = r'''
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(child: Text('Home')),
    );
  }
}
''';

  /// Ensures lib/main.dart, lib/app.dart, lib/routes.dart and lib/screens/
  /// exist. Creates only missing items; does not overwrite existing files.
  static Future<void> ensure(String projectRootPath) async {
    final libDir = Directory(p.join(projectRootPath, 'lib'));
    if (!await libDir.exists()) return;

    final screensDir = Directory(p.join(libDir.path, 'screens'));
    if (!await screensDir.exists()) {
      await screensDir.create(recursive: true);
    }

    await _createIfMissing(File(p.join(screensDir.path, 'home_screen.dart')), _homeScreenDart);
    await _createIfMissing(File(p.join(libDir.path, 'routes.dart')), _routesDart);
    await _createIfMissing(File(p.join(libDir.path, 'app.dart')), _appDart);
    await _createIfMissing(File(p.join(libDir.path, 'main.dart')), _mainDart);
  }

  static Future<void> _createIfMissing(File file, String content) async {
    if (await file.exists()) return;
    await file.writeAsString(content.trim());
  }
}
