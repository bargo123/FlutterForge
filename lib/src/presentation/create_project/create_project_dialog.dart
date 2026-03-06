import 'package:ai_flutter_generator/core/di/injection.dart';
import 'package:ai_flutter_generator/src/presentation/create_project/bloc/create_project_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text_style.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateProjectDialog extends StatefulWidget {
  const CreateProjectDialog({super.key, required this.createProject});
  final Future<void> Function(String projectName, String projectPath)
  createProject;

  @override
  State<CreateProjectDialog> createState() => _CreateProjectDialogState();
}

class _CreateProjectDialogState extends State<CreateProjectDialog> {
  final _projectNameController = TextEditingController();
  final _projectPathController = TextEditingController();

  @override
  void dispose() {
    _projectNameController.dispose();
    _projectPathController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);
    
    return BlocProvider(
      create: (context) => getIt<CreateProjectBloc>(),
      child: Dialog(
        backgroundColor: theme.colors.backgroundPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FlutterForgeText(
                  'New project',
                  style: FlutterForgeTextStyles.heading3Light,
                  textColor: theme.colors.foregroundPrimary,
                ),
                const SizedBox(height: 20),
                FlutterForgeText(
                  'Project name',
                  style: FlutterForgeTextStyles.bodySmallBold,
                  textColor: theme.colors.foregroundPrimary,
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _projectNameController,
                  decoration: InputDecoration(
                    hintText: 'Enter project name',
                    hintStyle: TextStyle(
                      color: theme.colors.foregroundDisabled,
                      fontSize: 14,
                    ),
                    filled: true,
                    fillColor: theme.colors.backgroundSecondary,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: theme.colors.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: theme.colors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: theme.colors.primary,
                        width: 1.5,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                FlutterForgeText(
                  'Project path',
                  style: FlutterForgeTextStyles.bodySmallBold,
                  textColor: theme.colors.foregroundPrimary,
                ),
                const SizedBox(height: 6),
                TextField(
                  readOnly: true,

                  onTap: () async {
                    final String? path = await getDirectoryPath(
                      confirmButtonText: 'Select Project Folder',
                    );
                    _projectPathController.text = path ?? '';
                  },
                  controller: _projectPathController,
                  decoration: InputDecoration(
                    hintText: 'Enter or choose folder path',
                    hintStyle: TextStyle(
                      color: theme.colors.foregroundDisabled,
                      fontSize: 14,
                    ),
                    filled: true,
                    fillColor: theme.colors.backgroundSecondary,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: theme.colors.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: theme.colors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: theme.colors.primary,
                        width: 1.5,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colors.backgroundSecondary,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: theme.colors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FlutterForgeText(
                        'Template',
                        style: FlutterForgeTextStyles.bodySmallBold,
                        textColor: theme.colors.foregroundSecondary,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.architecture,
                            size: 18,
                            color: theme.colors.foregroundPrimary,
                          ),
                          const SizedBox(width: 8),
                          FlutterForgeText(
                            'Architecture: Clean Architecture',
                            style: FlutterForgeTextStyles.bodySmallLight,
                            textColor: theme.colors.foregroundPrimary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.tune,
                            size: 18,
                            color: theme.colors.foregroundPrimary,
                          ),
                          const SizedBox(width: 8),
                          FlutterForgeText(
                            'State management: Bloc',
                            style: FlutterForgeTextStyles.bodySmallLight,
                            textColor: theme.colors.foregroundPrimary,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: FlutterForgeText(
                        'Cancel',
                        style: FlutterForgeTextStyles.bodyBaseMedium,
                        textColor: theme.colors.foregroundSecondary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: () async {
                        final name = _projectNameController.text.trim();
                        final path = _projectPathController.text.trim();
                        if (name.isEmpty || path.isEmpty) return;

                        await widget.createProject(name, path);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: theme.colors.primary,
                        foregroundColor: theme.colors.baseBlack,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      child: FlutterForgeText(
                        'Create',
                        style: FlutterForgeTextStyles.bodyBaseMedium,
                        textColor: theme.colors.baseBlack,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
