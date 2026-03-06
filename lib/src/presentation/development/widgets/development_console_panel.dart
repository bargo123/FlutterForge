import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DevelopmentConsolePanel extends StatefulWidget {
  const DevelopmentConsolePanel({super.key, required this.logs});

  final List<String> logs;

  @override
  State<DevelopmentConsolePanel> createState() => _DevelopmentConsolePanelState();
}

class _DevelopmentConsolePanelState extends State<DevelopmentConsolePanel> {
  static const double _collapsedHeight = 40.0;
  static const double _expandedHeight = 200.0;
  bool _expanded = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(DevelopmentConsolePanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.logs.length > oldWidget.logs.length && _expanded) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        border: Border(top: BorderSide(color: theme.colors.border)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: SizedBox(
              height: _collapsedHeight,
              child: Row(
                children: [
                  Icon(
                    _expanded ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up,
                    color: theme.colors.foregroundSecondary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Console',
                    style: TextStyle(
                      color: theme.colors.foregroundSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (widget.logs.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    Text(
                      '${widget.logs.length} lines',
                      style: TextStyle(
                        color: theme.colors.foregroundDisabled,
                        fontSize: 11,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(
                            text: widget.logs.join('\n'),
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Logs copied to clipboard'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.copy_rounded,
                        size: 18,
                        color: theme.colors.foregroundSecondary,
                      ),
                      tooltip: 'Copy all logs',
                      style: IconButton.styleFrom(
                        minimumSize: const Size(32, 32),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Container(
              height: _expandedHeight,
              constraints: const BoxConstraints(maxHeight: _expandedHeight),
              color: const Color(0xFF1E1E1E),
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                itemCount: widget.logs.length,
                itemBuilder: (context, index) {
                  return SelectableText(
                    widget.logs[index],
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                      color: Color(0xFFD4D4D4),
                      height: 1.4,
                    ),
                  );
                },
              ),
            ),
            crossFadeState:
                _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}
