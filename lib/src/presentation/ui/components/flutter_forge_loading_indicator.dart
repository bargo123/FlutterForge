import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';

/// Custom loading indicator using Wave spinner from flutter_spinkit
/// Replaces CircularProgressIndicator throughout the app
class FlutterForgeLoadingIndicator extends StatelessWidget {
  /// Size of the loading indicator (default: 50.0)
  final double size;
  
  /// Color of the loading indicator (default: theme tertiary color)
  final Color? color;

  const FlutterForgeLoadingIndicator({
    super.key,
    this.size = 50.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);
    final indicatorColor = color ?? theme.colors.tertiary;
    
    return SpinKitWave(
      color: indicatorColor,
      size: size,
    );
  }
}



