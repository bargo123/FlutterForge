import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme_data.dart';
import 'package:flutter/material.dart';

class FlutterForgeTheme extends InheritedWidget {
  final FlutterForgeThemeData data;

  const FlutterForgeTheme({super.key, required this.data, required super.child});

  static FlutterForgeThemeData of(BuildContext context) {
    final FlutterForgeTheme? inheritedTheme = context
        .dependOnInheritedWidgetOfExactType<FlutterForgeTheme>();
    assert(inheritedTheme != null, 'No thme found in context');
    return inheritedTheme!.data;
  }

  @override
  bool updateShouldNotify(covariant FlutterForgeTheme oldWidget) {
    return data != oldWidget.data;
  }
}
