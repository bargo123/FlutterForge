import 'package:ai_flutter_generator/src/presentation/development/bloc/development_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatPanel extends StatelessWidget {
  const ChatPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: theme.colors.border)),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  context.read<DevelopmentBloc>().add(
                        const DevelopmentEvent.hotReloadRequested(),
                      );
                },
                icon: Icon(
                  Icons.refresh_rounded,
                  color: theme.colors.foregroundPrimary,
                  size: 20,
                ),
                tooltip: 'Hot reload',
              ),
              Text(
                'Hot reload',
                style: TextStyle(
                  color: theme.colors.foregroundSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: BlocBuilder<DevelopmentBloc, DevelopmentState>(
            buildWhen: (a, b) =>
                a.messages != b.messages || a.isArchitectBusy != b.isArchitectBusy,
            builder: (context, state) {
              if (state.messages.isEmpty && !state.isArchitectBusy) {
                return Center(
                  child: FlutterForgeText(
                    'Send a message to start',
                    style: FlutterForgeTextStyles.bodySmallLight,
                    textColor: theme.colors.foregroundDisabled,
                  ),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                itemCount: state.messages.length + (state.isArchitectBusy ? 1 : 0),
                itemBuilder: (context, index) {
                  if (state.isArchitectBusy && index == state.messages.length) {
                    return const _ChatBubble(
                      isUser: false,
                      text: '…',
                    );
                  }
                  final msg = state.messages[index];
                  return _ChatBubble(
                    isUser: msg.isUser,
                    text: msg.text,
                  );
                },
              );
            },
          ),
        ),
        BlocBuilder<DevelopmentBloc, DevelopmentState>(
          buildWhen: (a, b) => a.isArchitectBusy != b.isArchitectBusy,
          builder: (context, state) {
            return _ChatInput(disabled: state.isArchitectBusy);
          },
        ),
      ],
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.isUser, required this.text});

  final bool isUser;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.85,
        ),
        decoration: BoxDecoration(
          color: isUser
              ? theme.colors.primary
              : theme.colors.backgroundSecondary,
          borderRadius: BorderRadius.circular(12),
          border: isUser ? null : Border.all(color: theme.colors.border),
        ),
        child: FlutterForgeText(
          text,
          style: FlutterForgeTextStyles.bodySmallLight,
          textColor: isUser ? theme.colors.baseBlack : theme.colors.foregroundPrimary,
        ),
      ),
    );
  }
}

class _ChatInput extends StatefulWidget {
  const _ChatInput({this.disabled = false});

  final bool disabled;

  @override
  State<_ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<_ChatInput> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    if (widget.disabled) return;
    final text = _controller.text;
    context.read<DevelopmentBloc>().add(DevelopmentEvent.messageSent(text));
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colors.backgroundSecondary,
        border: Border(top: BorderSide(color: theme.colors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              enabled: !widget.disabled,
              decoration: InputDecoration(
                hintText: 'Message...',
                hintStyle: TextStyle(color: theme.colors.foregroundDisabled),
                filled: true,
                fillColor: theme.colors.backgroundPrimary,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: theme.colors.border),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
              ),
              style: TextStyle(color: theme.colors.foregroundPrimary),
              onSubmitted: (_) => _send(),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: widget.disabled ? null : _send,
            icon: Icon(
              Icons.send_rounded,
              color: widget.disabled
                  ? theme.colors.foregroundDisabled
                  : theme.colors.foregroundPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
