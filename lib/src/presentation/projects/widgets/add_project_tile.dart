import 'package:ai_flutter_generator/src/presentation/routes/app_routes.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text_style.dart';
import 'package:flutter/material.dart';

/// Tappable tile with + icon that navigates to the create project screen.
class AddProjectTile extends StatelessWidget {
  const AddProjectTile({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Material(
      color: theme.colors.backgroundSecondary,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.of(context).pushNamed(AppRoutes.createProject);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.add_rounded,
                size: 24,
                color: theme.colors.foregroundSecondary,
              ),
              const SizedBox(width: 12),
              FlutterForgeText(
                'New project',
                style: FlutterForgeTextStyles.bodyBaseMedium,
                textColor: theme.colors.foregroundSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
