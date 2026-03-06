import 'package:ai_flutter_generator/core/di/injection.dart';
import 'package:ai_flutter_generator/src/data/models/db/project_model.dart';
import 'package:ai_flutter_generator/src/presentation/create_project/create_project_screen.dart';
import 'package:ai_flutter_generator/src/presentation/development/bloc/development_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/development/development_screen.dart';
import 'package:ai_flutter_generator/src/presentation/projects/projects_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app_routes.dart';

/// Builds [Route] for [routeName]. Returns null if unknown.
Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.projects:
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => const ProjectsScreen(),
      );
    case AppRoutes.createProject:
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => const CreateProjectScreen(),
      );
    case AppRoutes.development:
      final project = settings.arguments is ProjectModel
          ? settings.arguments as ProjectModel
          : null;
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => BlocProvider(
          create: (_) => getIt<DevelopmentBloc>(),
          child: DevelopmentScreen(project: project),
        ),
      );
    default:
      return null;
  }
}
