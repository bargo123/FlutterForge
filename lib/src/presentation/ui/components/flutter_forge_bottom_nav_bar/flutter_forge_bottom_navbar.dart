import 'package:flutter/material.dart';
import 'package:ai_flutter_generator/src/presentation/ui/components/flutter_forge_bottom_nav_bar/bottom_navbar.dart';
import 'package:ai_flutter_generator/src/presentation/ui/components/flutter_forge_bottom_nav_bar/bottom_navbar_items.dart';
import 'package:ai_flutter_generator/src/presentation/ui/components/flutter_forge_bottom_nav_bar/flutter_forge_bottom_navbar_items.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';

class FlutterForgeBottomNavbar extends StatelessWidget {
  const FlutterForgeBottomNavbar({
    super.key,
    required this.navItems,
    this.selectedIndex = 0,
    this.onNavBarCallBack,
  });
  final List<FlutterForgeBottomNavBarItems> navItems;
  final int selectedIndex;
  final void Function(int)? onNavBarCallBack;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);
    return Container(
      decoration: BoxDecoration(border: Border.all(color: theme.colors.border2),
        color: theme.colors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: BottomNavbar(
        onNavBarCallBack: onNavBarCallBack,
        initialIndex: selectedIndex,
        navItems: navItems
            .map(
              (e) => BottomNavbarItems(
                label: e.title,
                selectedIcon: e.selectedIcon,
                unselectedIcon: e.unselectedIcon,
                isSelected: false,
              ),
            )
            .toList(),
      ),
    );
  }
}

