import 'package:ai_flutter_generator/src/presentation/development/bloc/development_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceSelector extends StatelessWidget {
  const DeviceSelector({super.key, this.onReloadPreview});

  final VoidCallback? onReloadPreview;

  static const String _web = 'Web';
  static const String _iphone14 = 'iPhone 14';
  static const String _pixel7 = 'Pixel 7';

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return BlocBuilder<DevelopmentBloc, DevelopmentState>(
      buildWhen: (a, b) =>
          a.selectedDevice != b.selectedDevice ||
          a.previewUrl != b.previewUrl,
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: theme.colors.backgroundSecondary,
            border: Border(bottom: BorderSide(color: theme.colors.border)),
          ),
          child: Row(
            children: [
              _DeviceChip(
                label: _web,
                isSelected: state.selectedDevice == PreviewDevice.web,
                onTap: () => context.read<DevelopmentBloc>().add(
                      DevelopmentEvent.deviceSelected(PreviewDevice.web),
                    ),
              ),
              const SizedBox(width: 8),
              _DeviceChip(
                label: _iphone14,
                isSelected: state.selectedDevice == PreviewDevice.iphone14,
                onTap: () => context.read<DevelopmentBloc>().add(
                      DevelopmentEvent.deviceSelected(PreviewDevice.iphone14),
                    ),
              ),
              const SizedBox(width: 8),
              _DeviceChip(
                label: _pixel7,
                isSelected: state.selectedDevice == PreviewDevice.pixel7,
                onTap: () => context.read<DevelopmentBloc>().add(
                      DevelopmentEvent.deviceSelected(PreviewDevice.pixel7),
                    ),
              ),
              if (state.previewUrl != null && onReloadPreview != null) ...[
                const Spacer(),
                IconButton(
                  onPressed: () {
                    print('[DeviceSelector] Reload preview tapped');
                    onReloadPreview?.call();
                  },
                  icon: const Icon(Icons.refresh_rounded, size: 20),
                  tooltip: 'Reload preview',
                  style: IconButton.styleFrom(
                    foregroundColor: theme.colors.foregroundPrimary,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _DeviceChip extends StatelessWidget {
  const _DeviceChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Material(
      color: isSelected ? theme.colors.primary : theme.colors.backgroundTertiary,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected
                  ? theme.colors.baseBlack
                  : theme.colors.foregroundPrimary,
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
