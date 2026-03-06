import 'package:flutter/material.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text_style.dart';
import 'package:ai_flutter_generator/src/presentation/ui/components/flutter_forge_loading_indicator.dart';

class FlutterForgeButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final Widget? icon;
  final double? height;
  const FlutterForgeButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.width,
    this.padding,
    this.icon,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);
    
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.colors.tertiary, // Base.Black
          foregroundColor: theme.colors.secondary, // Base.White
          disabledBackgroundColor: theme.colors.backgroundDisabled,
          disabledForegroundColor: theme.colors.foregroundDisabled,
          elevation: 5,
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: isLoading
            ? FlutterForgeLoadingIndicator(
                size: 20,
                color: theme.colors.secondary,
              )
             : Row(
              children: [
                icon != null ? icon! : const SizedBox.shrink(),
                  Text(
                  text,
                  style: FlutterForgeTextStyles.bodyBaseSemibold.copyWith(
                    color: theme.colors.secondary,
                  ),
                ),
              ],
            ),
      ),
    );
  }
}

