import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text_style.dart';
import 'package:flutter/material.dart';

class ProjectsErrorContent extends StatelessWidget {
  const ProjectsErrorContent({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: theme.colors.statusError,
            ),
            const SizedBox(height: 16),
            FlutterForgeText(
              'Something went wrong',
              style: FlutterForgeTextStyles.bodyBaseBold,
              textColor: theme.colors.foregroundPrimary,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            FlutterForgeText(
              message,
              style: FlutterForgeTextStyles.bodySmallLight,
              textColor: theme.colors.foregroundSecondary,
              textAlign: TextAlign.center,
              maxLines: 5,
            ),
          ],
        ),
      ),
    );
  }
}
