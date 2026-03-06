import 'dart:async';

import 'package:ai_flutter_generator/ai_architect/ai_service.dart';
import 'package:ai_flutter_generator/ai_architect/architect_executor.dart';
import 'package:ai_flutter_generator/ai_architect/architect_schema.dart';
import 'package:ai_flutter_generator/ai_architect/rollback_manager.dart';
import 'package:ai_flutter_generator/core/services/flutter_runner_service.dart';
import 'package:ai_flutter_generator/core/services/ollama_runner_service.dart';
import 'package:ai_flutter_generator/core/utils/project_structure_ensurer.dart';
import 'package:ai_flutter_generator/src/data/models/db/project_model.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:path/path.dart' as p;

part 'development_event.dart';
part 'development_state.dart';
part 'development_bloc.freezed.dart';

class DevelopmentBloc extends Bloc<DevelopmentEvent, DevelopmentState> {
  DevelopmentBloc({
    required FlutterRunnerService flutterRunnerService,
    OllamaRunnerService? ollamaRunnerService,
    AIService? aiService,
  })  : _flutterRunnerService = flutterRunnerService,
        _ollamaRunner = ollamaRunnerService,
        _aiService = aiService ?? AIService(),
        super(const DevelopmentState()) {
    on<_DividerRatioChanged>(_onDividerRatioChanged);
    on<_DeviceSelected>(_onDeviceSelected);
    on<_MessageSent>(_onMessageSent);
    on<_ArchitectResponseReceived>(_onArchitectResponseReceived);
    on<_DevelopmentStarted>(_onDevelopmentStarted);
    on<_HotReloadRequested>(_onHotReloadRequested);
    on<_DevelopmentStopped>(_onDevelopmentStopped);
    on<_LogLineReceived>(_onLogLineReceived);
    on<_PreviewUrlSetManually>(_onPreviewUrlSetManually);
  }

  final FlutterRunnerService _flutterRunnerService;
  final OllamaRunnerService? _ollamaRunner;
  final AIService _aiService;
  StreamSubscription<String>? _logsSubscription;

  void _onDividerRatioChanged(
    _DividerRatioChanged event,
    Emitter<DevelopmentState> emit,
  ) {
    print('[DevBloc] dividerRatioChanged ratio=${event.ratio}');
    final ratio = event.ratio.clamp(0.2, 0.8);
    emit(state.copyWith(dividerRatio: ratio));
  }

  void _onDeviceSelected(
    _DeviceSelected event,
    Emitter<DevelopmentState> emit,
  ) {
    print('[DevBloc] deviceSelected device=${event.device}');
    emit(state.copyWith(selectedDevice: event.device));
  }

  void _onMessageSent(
    _MessageSent event,
    Emitter<DevelopmentState> emit,
  ) {
    final text = event.text.trim();
    print('[DevBloc] messageSent text.length=${text.length}');
    if (text.isEmpty) return;
    final message = ChatMessage(isUser: true, text: text);
    final projectRoot = state.projectRoot;
    emit(state.copyWith(
      messages: [...state.messages, message],
      isArchitectBusy: true,
    ));
    _runArchitect(text, projectRoot);
  }

  void _runArchitect(String userRequest, String? projectRoot) async {
    String responseMessage;
    try {
      var json = await _requestWithBundledOllama(userRequest);
      responseMessage = await _handlePlan(json, projectRoot);
    } on AIServiceException catch (e) {
      if (e.message.contains('No AI model installed') &&
          _ollamaRunner != null &&
          _ollamaRunner.isRunning) {
        try {
          await _ollamaRunner.ensureModel('deepseek-coder');
          final json = await _aiService.request(userRequest);
          responseMessage = await _handlePlan(json, projectRoot);
        } on OllamaRunnerException catch (pullErr) {
          responseMessage = 'AI error: Could not download model. ${pullErr.message}';
        } on AIServiceException catch (retryErr) {
          responseMessage = 'AI error: ${retryErr.message}';
        } catch (retryErr) {
          responseMessage = 'Error: $retryErr';
        }
      } else if (e.message.contains('not valid JSON')) {
        try {
          final json = await _requestWithBundledOllama(userRequest);
          responseMessage = await _handlePlan(json, projectRoot);
        } catch (retryErr) {
          responseMessage = 'AI error: ${e.message}';
        }
      } else {
        responseMessage = 'AI error: ${e.message}';
      }
    } on ArchitectSchemaException catch (e) {
      responseMessage = 'Invalid plan: ${e.message}';
    } on OllamaRunnerException catch (e) {
      responseMessage = 'AI error: ${e.message}';
    } catch (e) {
      responseMessage = 'Error: $e';
    }
    add(DevelopmentEvent.architectResponseReceived(responseMessage));
  }

  Future<String> _handlePlan(
    Map<String, dynamic> json,
    String? projectRoot,
  ) async {
    final plan = ArchitectSchema.parseAndValidate(json);
    if (plan.operations.isEmpty) {
      return 'No changes planned. Try being more specific.';
    }
    if (projectRoot != null && projectRoot.isNotEmpty) {
      try {
        await RollbackManager(projectRoot: projectRoot)
            .executeWithRollback(plan);
        return 'Applied ${plan.operations.length} operation(s). Run hot reload to see changes.';
      } on RollbackManagerException catch (e) {
        return 'Rollback: ${e.message}';
      } on ArchitectExecutorException catch (e) {
        return 'Execution error: ${e.message}';
      }
    }
    return 'Planned ${plan.operations.length} operation(s). Start a project to apply changes.';
  }

  /// Calls AI; if connection refused, starts bundled Ollama and retries once.
  Future<Map<String, dynamic>> _requestWithBundledOllama(String userRequest) async {
    try {
      return await _aiService.request(userRequest);
    } on AIServiceException catch (e) {
      final msg = e.message;
      final shouldTryBundled = _ollamaRunner != null &&
          (msg.contains('Connection refused') ||
              msg.contains('not running') ||
              msg.contains('SocketException'));
      if (!shouldTryBundled) rethrow;
      try {
        await _ollamaRunner.start();
        return await _aiService.request(userRequest);
      } on OllamaRunnerException catch (runnerError) {
        throw AIServiceException(
          'Built-in AI failed to start: ${runnerError.message}. '
          'You can install Ollama (ollama.com) and run it for the same feature.',
        );
      }
    }
  }

  void _onArchitectResponseReceived(
    _ArchitectResponseReceived event,
    Emitter<DevelopmentState> emit,
  ) {
    final message = ChatMessage(isUser: false, text: event.message);
    emit(state.copyWith(
      messages: [...state.messages, message],
      isArchitectBusy: false,
    ));
  }

  Future<void> _onDevelopmentStarted(
    _DevelopmentStarted event,
    Emitter<DevelopmentState> emit,
  ) async {
    final projectRootPath = p.join(event.project.path, event.project.name);
    print('[DevBloc] developmentStarted projectRootPath=$projectRootPath');
    await _logsSubscription?.cancel();
    _logsSubscription = null;

    await ProjectStructureEnsurer.ensure(projectRootPath);

    emit(state.copyWith(
      previewUrl: 'http://localhost:3000',
      isRunning: true,
      isCompiling: true,
      runError: null,
      logs: [],
      projectRoot: projectRootPath,
    ));
    print('[DevBloc] emitted isRunning=true isCompiling=true');

    try {
      await _flutterRunnerService.startWebProject(projectRootPath);
      print('[DevBloc] startWebProject completed, subscribing to logs');
    } on FlutterRunnerException catch (e) {
      print('[DevBloc] FlutterRunnerException: ${e.message}');
      emit(state.copyWith(
        isRunning: false,
        isCompiling: false,
        previewUrl: null,
        runError: e.message,
      ));
      return;
    }

    _logsSubscription =
        _flutterRunnerService.logsStream.listen((line) => add(DevelopmentEvent.logLineReceived(line)));
  }

  void _onLogLineReceived(
    _LogLineReceived event,
    Emitter<DevelopmentState> emit,
  ) {
    final newLogs = [...state.logs, event.line];
    final isReady = event.line.contains('Serving') ||
        event.line.contains('Debug service listening') ||
        event.line.contains('Running on') ||
        event.line.contains('Listening on') ||
        event.line.contains('localhost:3000');
    if (isReady) print('[DevBloc] logLineReceived isReady=true');
    emit(state.copyWith(
      logs: newLogs,
      isCompiling: isReady ? false : state.isCompiling,
    ));
  }

  void _onHotReloadRequested(
    _HotReloadRequested event,
    Emitter<DevelopmentState> emit,
  ) {
    print('[DevBloc] hotReloadRequested');
    _flutterRunnerService.hotReload();
  }

  void _onPreviewUrlSetManually(
    _PreviewUrlSetManually event,
    Emitter<DevelopmentState> emit,
  ) {
    print('[DevBloc] previewUrlSetManually url=${event.url}');
    emit(state.copyWith(previewUrl: event.url, runError: null));
  }

  Future<void> _onDevelopmentStopped(
    _DevelopmentStopped event,
    Emitter<DevelopmentState> emit,
  ) async {
    print('[DevBloc] developmentStopped');
    await _logsSubscription?.cancel();
    _logsSubscription = null;
    await _flutterRunnerService.stop();
    emit(state.copyWith(
      isRunning: false,
      isCompiling: false,
      previewUrl: null,
      projectRoot: null,
    ));
    print('[DevBloc] emitted isRunning=false previewUrl=null');
  }

  @override
  Future<void> close() async {
    print('[DevBloc] close');
    await _logsSubscription?.cancel();
    await _flutterRunnerService.stop();
    return super.close();
  }
}
