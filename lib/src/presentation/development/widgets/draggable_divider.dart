import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:flutter/material.dart';

class DraggableDivider extends StatelessWidget {
  const DraggableDivider({
    super.key,
    required this.onDragUpdate,
  });

  final void Function(double deltaRatio) onDragUpdate;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragUpdate: (details) {
        final deltaRatio = details.delta.dx / screenWidth;
        onDragUpdate(deltaRatio);
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.resizeColumn,
        child: Container(
          width: 6,
          color: theme.colors.divider,
          child: Center(
            child: Container(
              width: 2,
              height: 40,
              decoration: BoxDecoration(
                color: theme.colors.foregroundDisabled,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
