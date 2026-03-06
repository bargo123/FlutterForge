import 'package:ai_flutter_generator/src/presentation/create_project/create_project_screen.dart';
import 'package:ai_flutter_generator/src/presentation/projects/bloc/projects_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/projects/widgets/error_content.dart';
import 'package:ai_flutter_generator/src/presentation/projects/widgets/projects_list.dart';
import 'package:ai_flutter_generator/src/presentation/ui/components/flutter_forge_loading_indicator.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Scaffold(
      backgroundColor: theme.colors.backgroundPrimary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FlutterForgeText(
                'Projects',
                style: FlutterForgeTextStyles.heading3Light,
                textColor: theme.colors.foregroundPrimary,
              ),
              const SizedBox(height: 8),
              FlutterForgeText(
                'Your Flutter projects and workspaces.',
                style: FlutterForgeTextStyles.bodySmallLight,
                textColor: theme.colors.foregroundSecondary,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: BlocBuilder<ProjectsBloc, ProjectsState>(
                  builder: (context, state) {
                    return state.projectsProcessingState.when(
                      success: () => ProjectsList(projects: state.projects),
                      empty: () => const CreateProjectScreen(),
                      loading: () => const FlutterForgeLoadingIndicator(),
                      error: (message) =>
                          ProjectsErrorContent(message: message),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
