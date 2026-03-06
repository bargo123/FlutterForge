import 'package:ai_flutter_generator/core/di/injection.dart';
import 'package:ai_flutter_generator/core/services/db_service.dart';
import 'package:ai_flutter_generator/src/presentation/routes/app_routes.dart';
import 'package:ai_flutter_generator/src/presentation/routes/app_router.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme_data.dart';
import 'package:flutter/material.dart';

void main() async {
  configureDependencies();
  WidgetsFlutterBinding.ensureInitialized();
  await getIt<DbService>().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: ColorScheme.dark(
          surface: const Color(0xFF121212),
          primary: const Color(0xFFE5E5E5),
          onSurface: const Color(0xFFFAFAFA),
          onPrimary: const Color(0xFF121212),
        ),
      ),
      initialRoute: AppRoutes.projects,
      onGenerateRoute: onGenerateRoute,
      builder: (context, child) =>
          FlutterForgeTheme(data: appTheme, child: child!),
    );
  }
}
