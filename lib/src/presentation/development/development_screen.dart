import 'package:ai_flutter_generator/src/data/models/db/project_model.dart';
import 'package:ai_flutter_generator/src/presentation/development/bloc/development_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/development/widgets/chat_panel.dart';
import 'package:ai_flutter_generator/src/presentation/development/widgets/development_console_panel.dart';
import 'package:ai_flutter_generator/src/presentation/development/widgets/draggable_divider.dart';
import 'package:ai_flutter_generator/src/presentation/development/widgets/preview_panel.dart';
import 'package:ai_flutter_generator/src/presentation/ui/theme/flutter_forge_theme.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text.dart';
import 'package:ai_flutter_generator/src/presentation/ui/typography/flutter_forge_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DevelopmentScreen extends StatefulWidget {
  const DevelopmentScreen({super.key, this.project});

  final ProjectModel? project;

  @override
  State<DevelopmentScreen> createState() => _DevelopmentScreenState();
}

class _DevelopmentScreenState extends State<DevelopmentScreen> {
  @override
  void initState() {
    super.initState();
    print('[DevScreen] initState project=${widget.project?.name}');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.project != null && mounted) {
        print('[DevScreen] postFrameCallback dispatching developmentStarted');
        context.read<DevelopmentBloc>().add(
              DevelopmentEvent.developmentStarted(widget.project!),
            );
      } else {
        print('[DevScreen] postFrameCallback skipped project=${widget.project} mounted=$mounted');
      }
    });
  }

  @override
  void dispose() {
    print('[DevScreen] dispose dispatching developmentStopped');
    if (mounted) {
      context.read<DevelopmentBloc>().add(
            DevelopmentEvent.developmentStopped(),
          );
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterForgeTheme.of(context);

    return Scaffold(
        backgroundColor: theme.colors.backgroundPrimary,
        appBar: AppBar(
          backgroundColor: theme.colors.backgroundPrimary,
          elevation: 0,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_rounded,
              color: theme.colors.foregroundPrimary,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: FlutterForgeText(
            widget.project?.name.isEmpty ?? true
                ? 'Development'
                : widget.project!.name,
            style: FlutterForgeTextStyles.bodyBaseBold,
            textColor: theme.colors.foregroundPrimary,
          ),
        ),
        body: BlocBuilder<DevelopmentBloc, DevelopmentState>(
          buildWhen: (a, b) =>
              a.dividerRatio != b.dividerRatio || a.logs != b.logs,
          builder: (context, state) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final totalWidth = constraints.maxWidth;
                const dividerWidth = 6.0;
                final leftWidth =
                    (totalWidth * state.dividerRatio) - (dividerWidth / 2);

                return Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          SizedBox(
                            width: leftWidth.clamp(0.0, double.infinity),
                            child: Container(
                              color: theme.colors.backgroundSecondary,
                              child: const ChatPanel(),
                            ),
                          ),
                          DraggableDivider(
                            onDragUpdate: (deltaRatio) {
                              context.read<DevelopmentBloc>().add(
                                    DevelopmentEvent.dividerRatioChanged(
                                      state.dividerRatio + deltaRatio,
                                    ),
                                  );
                            },
                          ),
                          Expanded(
                            child: PreviewPanel(project: widget.project),
                          ),
                        ],
                      ),
                    ),
                    DevelopmentConsolePanel(logs: state.logs),
                  ],
                );
              },
            );
          },
        ),
    );
  }
}
