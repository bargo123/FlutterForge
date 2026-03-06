import 'package:ai_flutter_generator/core/utils/privacy_settings_launcher.dart';
import 'package:ai_flutter_generator/core/utils/run_in_terminal_launcher.dart';
import 'package:ai_flutter_generator/src/data/models/db/project_model.dart';
import 'package:ai_flutter_generator/src/presentation/development/bloc/development_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/development/widgets/device_selector.dart';
import 'package:path/path.dart' as p;
import 'package:ai_flutter_generator/src/presentation/ui/components/flutter_forge_loading_indicator.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PreviewPanel extends StatefulWidget {
  const PreviewPanel({super.key, this.project});

  final ProjectModel? project;

  @override
  State<PreviewPanel> createState() => _PreviewPanelState();
}

class _PreviewPanelState extends State<PreviewPanel> {
  final GlobalKey<_PreviewWebViewState> _webViewKey = GlobalKey<_PreviewWebViewState>();

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DeviceSelector(
          onReloadPreview: () {
            print('[PreviewPanel] reload preview requested');
            _webViewKey.currentState?.reload();
          },
        ),
        Expanded(
          child: Container(
            color: theme.colors.backgroundPrimary,
            child: BlocBuilder<DevelopmentBloc, DevelopmentState>(
              buildWhen: (a, b) =>
                  a.isCompiling != b.isCompiling ||
                  a.previewUrl != b.previewUrl ||
                  a.selectedDevice != b.selectedDevice ||
                  a.runError != b.runError,
              builder: (context, state) {
                if (state.isCompiling) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const FlutterForgeLoadingIndicator(size: 48),
                        const SizedBox(height: 16),
                        FlutterForgeText(
                          'Compiling project...',
                          style: FlutterForgeTextStyles.bodySmallLight,
                          textColor: theme.colors.foregroundSecondary,
                        ),
                      ],
                    ),
                  );
                }

                if (state.previewUrl == null) {
                  final runError = state.runError ?? 'Preview not running';
                  final isPermissionError = runError.contains('blocked') ||
                      runError.contains('Operation not permitted') ||
                      runError.contains('Full Disk Access') ||
                      runError.contains('getcwd') ||
                      runError.contains('shell-init');
                  final projectRootPath = widget.project != null
                      ? p.join(widget.project!.path, widget.project!.name)
                      : null;
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FlutterForgeText(
                            runError,
                            style: FlutterForgeTextStyles.bodySmallLight,
                            textColor: theme.colors.foregroundDisabled,
                            textAlign: TextAlign.center,
                          ),
                          if (isPermissionError) ...[
                            const SizedBox(height: 16),
                            Text(
                              projectRootPath != null
                                  ? 'On macOS the app can\'t start Flutter for you. Use the button below to start the server in Terminal, then reload the preview here.'
                                  : 'Add this app or Terminal to Full Disk Access in System Settings, then restart the app.',
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.colors.foregroundSecondary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              alignment: WrapAlignment.center,
                              children: [
                                if (projectRootPath != null)
                                  FilledButton.icon(
                                    onPressed: () async {
                                      print('[PreviewPanel] Run in Terminal pressed path=$projectRootPath');
                                      final message = await RunInTerminalLauncher
                                          .openTerminalAndRunFlutter(
                                              projectRootPath);
                                      if (context.mounted) {
                                        if (message != null) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(message),
                                              duration: const Duration(seconds: 6),
                                            ),
                                          );
                                        }
                                        print('[PreviewPanel] dispatching previewUrlSetManually');
                                        context.read<DevelopmentBloc>().add(
                                              const DevelopmentEvent
                                                  .previewUrlSetManually(
                                                'http://localhost:3000',
                                              ),
                                            );
                                      }
                                    },
                                    icon: const Icon(Icons.terminal, size: 18),
                                    label: const Text('Run in Terminal'),
                                    style: FilledButton.styleFrom(
                                      backgroundColor: theme.colors.primary,
                                      foregroundColor: theme.colors.baseBlack,
                                    ),
                                  ),
                                OutlinedButton.icon(
                                  onPressed: () =>
                                      PrivacySettingsLauncher.openFullDiskAccessSettings(),
                                  icon: const Icon(Icons.settings, size: 18),
                                  label: const Text('Open Full Disk Access'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: theme.colors.foregroundPrimary,
                                    side: BorderSide(color: theme.colors.border),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            if (projectRootPath != null)
                              Text(
                                'A Terminal window will open and start the server. When you see "Serving..." there, reload the preview above.',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: theme.colors.foregroundDisabled,
                                ),
                                textAlign: TextAlign.center,
                              ),
                          ],
                        ],
                      ),
                    ),
                  );
                }

                switch (state.selectedDevice) {
                  case PreviewDevice.web:
                    return _PreviewWebView(
                      key: _webViewKey,
                      url: state.previewUrl!,
                    );
                  case PreviewDevice.iphone14:
                    return _DeviceFrame(
                      width: 390,
                      height: 844,
                      label: 'iPhone 14',
                      child: _PreviewWebView(
                        key: _webViewKey,
                        url: state.previewUrl!,
                      ),
                    );
                  case PreviewDevice.pixel7:
                    return _DeviceFrame(
                      width: 412,
                      height: 915,
                      label: 'Pixel 7',
                      child: _PreviewWebView(
                        key: _webViewKey,
                        url: state.previewUrl!,
                      ),
                    );
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _PreviewWebView extends StatefulWidget {
  const _PreviewWebView({super.key, required this.url});

  final String url;

  @override
  State<_PreviewWebView> createState() => _PreviewWebViewState();
}

class _PreviewWebViewState extends State<_PreviewWebView> {
  late final WebViewController _controller = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    ..loadRequest(Uri.parse(widget.url));

  @override
  void initState() {
    super.initState();
    print('[PreviewPanel] WebView initState loadRequest url=${widget.url}');
  }

  void reload() {
    print('[PreviewPanel] WebView reload() url=${widget.url}');
    _controller.loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: _controller);
  }
}

class _DeviceFrame extends StatelessWidget {
  const _DeviceFrame({
    required this.width,
    required this.height,
    required this.label,
    required this.child,
  });

  final double width;
  final double height;
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);
    const padding = 12.0;
    const labelHeight = 28.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth - (padding * 2);
        final maxH = constraints.maxHeight - (padding * 2) - labelHeight;
        final scaleW = maxW / width;
        final scaleH = maxH / height;
        final scale = (scaleW < 1 || scaleH < 1)
            ? (scaleW < scaleH ? scaleW : scaleH).clamp(0.1, 1.0)
            : 1.0;
        final scaledWidth = width * scale;
        final scaledHeight = height * scale;

        return Center(
          child: Container(
            decoration: BoxDecoration(
              color: theme.colors.baseBlack,
              borderRadius: BorderRadius.circular(36 * scale),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            padding: EdgeInsets.all(padding * scale),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: theme.colors.foregroundSecondary,
                    fontSize: 12 * scale,
                  ),
                ),
                SizedBox(height: 8 * scale),
                ClipRRect(
                  borderRadius: BorderRadius.circular(24 * scale),
                  child: SizedBox(
                    width: scaledWidth,
                    height: scaledHeight,
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
