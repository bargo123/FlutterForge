import 'package:ai_flutter_generator/core/di/injection.dart';
import 'package:ai_flutter_generator/src/presentation/projects/bloc/projects_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/projects/widgets/projects_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<ProjectsBloc>()..add(ProjectsEvent.getProjects()),
      child: const ProjectsView(),
    );
  }
}
