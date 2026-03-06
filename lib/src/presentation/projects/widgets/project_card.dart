import 'package:ai_flutter_generator/src/data/models/db/project_model.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text_style.dart';
import 'package:flutter/material.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    this.onTap,
    this.onDelete,
  });

  final ProjectModel project;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  static String _formatDate(DateTime date) {
    final y = date.year;
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Material(
      color: theme.colors.backgroundSecondary,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: theme.colors.accent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.folder_rounded,
                  color: theme.colors.foregroundSecondary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FlutterForgeText(
                      project.name.isEmpty ? 'Unnamed project' : project.name,
                      style: FlutterForgeTextStyles.bodyBaseBold,
                      textColor: theme.colors.foregroundPrimary,
                      maxLines: 1,
                    ),
                    const SizedBox(height: 4),
                    FlutterForgeText(
                      project.path,
                      style: FlutterForgeTextStyles.bodySmallLight,
                      textColor: theme.colors.foregroundSecondary,
                      maxLines: 1,
                    ),
                    const SizedBox(height: 4),
                    FlutterForgeText(
                      'Created ${_formatDate(project.createdAt)}',
                      style: FlutterForgeTextStyles.bodySmallLight,
                      textColor: theme.colors.foregroundDisabled,
                    ),
                  ],
                ),
              ),
              if (onDelete != null)
                IconButton(
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    color: theme.colors.foregroundSecondary,
                    size: 22,
                  ),
                  onPressed: onDelete,
                  tooltip: 'Delete project',
                ),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colors.foregroundDisabled,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
