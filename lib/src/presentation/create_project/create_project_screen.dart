import 'package:ai_flutter_generator/core/di/injection.dart';
import 'package:ai_flutter_generator/src/presentation/create_project/bloc/create_project_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/create_project/create_project_dialog.dart';
import 'package:ai_flutter_generator/src/presentation/ui/components/toasts.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text_style.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateProjectScreen extends StatelessWidget {
  const CreateProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);
    return BlocProvider(
      create: (context) => getIt<CreateProjectBloc>(),
      child: BlocListener<CreateProjectBloc, CreateProjectState>(
        listener: (context, state) {
          if (state.createProjectProcessingState ==
              CreateProjectProcessingState.loading()) {
            FlutterForgeToasts.showLoading(context);
          }
          if (state.createProjectProcessingState ==
                  CreateProjectProcessingState.success()) {
            Navigator.of(context).pop();
            FlutterForgeToasts.hideLoading(context);

          }
          if(state.createProjectProcessingState == CreateProjectProcessingState.error("")) {
            FlutterForgeToasts.hideLoading(context);

          }
        },
        child: Scaffold(
          backgroundColor: theme.colors.backgroundPrimary,
          appBar: Navigator.of(context).canPop()
              ? AppBar(
                  backgroundColor: theme.colors.backgroundPrimary,
                  elevation: 0,
                  leading: IconButton(
                    icon: Icon(
                      Icons.arrow_back_rounded,
                      color: theme.colors.foregroundPrimary,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                )
              : null,
          body: Padding(
            padding: const EdgeInsets.all(40),
            child: Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.5,
                decoration: BoxDecoration(
                  color: theme.colors.backgroundSecondary,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    FlutterForgeText(
                      'Create a new project',
                      style: FlutterForgeTextStyles.heading3Light,
                      textColor: theme.colors.foregroundPrimary,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    FlutterForgeText(
                      'Create a new workspace and let AI help you design and build your app visually.',
                      style: FlutterForgeTextStyles.bodySmallLight,
                      textColor: theme.colors.foregroundSecondary,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    BlocBuilder<CreateProjectBloc, CreateProjectState>(
                      builder: (builderContext, state) {
                        return InkWell(
                          onTap: () {
                            showDialog<void>(
                              context: builderContext,
                              builder: (context) => BlocProvider.value(
                                value: builderContext.read<CreateProjectBloc>(),
                                child: CreateProjectDialog(
                                  createProject:
                                      (
                                        String projectName,
                                        String projectPath,
                                      ) async {
                                        builderContext.read<CreateProjectBloc>().add(
                                          CreateProjectEvent.createProject(
                                            projectName,
                                            projectPath,
                                          ),
                                        );
                                      },
                                ),
                              ),
                            );
                          },
                          child: DottedBorder(
                            options: CircularDottedBorderOptions(
                              dashPattern: [10, 5],
                              strokeWidth: 2,
                              padding: EdgeInsets.symmetric(
                                horizontal: 50,
                                vertical: 30,
                              ),
                              color: theme.colors.foregroundDisabled,
                            ),
                            child: Icon(
                              Icons.add,
                              size: 50,
                              color: theme.colors.foregroundDisabled,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    FlutterForgeText(
                      "Blank project",
                      style: FlutterForgeTextStyles.bodyBaseBold,
                      textColor: theme.colors.foregroundPrimary,
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
