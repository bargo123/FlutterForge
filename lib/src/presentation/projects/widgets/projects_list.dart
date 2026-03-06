import 'package:ai_flutter_generator/src/data/models/db/project_model.dart';
import 'package:ai_flutter_generator/src/presentation/projects/bloc/projects_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/projects/widgets/add_project_tile.dart';
import 'package:ai_flutter_generator/src/presentation/projects/widgets/project_card.dart';
import 'package:ai_flutter_generator/src/presentation/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProjectsList extends StatelessWidget {
  const ProjectsList({super.key, required this.projects});

  final List<ProjectModel> projects;

  Future<void> _confirmAndDelete(
    BuildContext context,
    ProjectModel project,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete project'),
        content: Text(
          'Delete "${project.name.isEmpty ? "Unnamed project" : project.name}"? '
          'The project folder will be removed from your device and the project will be removed from the list.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (context.mounted && confirmed == true) {
      context.read<ProjectsBloc>().add(ProjectsEvent.deleteProject(project));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.only(bottom: 12),
            itemCount: projects.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final project = projects[index];
              return ProjectCard(
                project: project,
                onTap: () => Navigator.of(context).pushNamed(
                  AppRoutes.development,
                  arguments: project,
                ),
                onDelete: () => _confirmAndDelete(context, project),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        const AddProjectTile(),
      ],
    );
  }
}
