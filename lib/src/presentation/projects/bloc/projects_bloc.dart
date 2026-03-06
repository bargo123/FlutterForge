import 'dart:async';
import 'dart:io';

import 'package:ai_flutter_generator/core/services/db_service.dart';
import 'package:ai_flutter_generator/src/data/models/db/project_model.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:path/path.dart' as p;
import 'package:isar/isar.dart';

part 'projects_event.dart';
part 'projects_state.dart';
part 'projects_bloc.freezed.dart';

class ProjectsBloc extends Bloc<ProjectsEvent, ProjectsState> {
  final DbService _dbService;
  StreamSubscription<List<ProjectModel>>? _projectsSubscription;

  ProjectsBloc({required DbService dbService})
      : _dbService = dbService,
        super(ProjectsState()) {
    on<_GetProjects>(_onGetProjects);
    on<_SyncProjects>(_onSyncProjects);
    on<_DeleteProject>(_onDeleteProject);
  }

  FutureOr<void> _onGetProjects(
    _GetProjects event,
    Emitter<ProjectsState> emit,
  ) async {
    try {
      _projectsSubscription = _dbService.isar.projectModels
          .where()
          .watch(fireImmediately: true)
          .listen((projects) {
        add(ProjectsEvent.syncProjects(projects));
      });
    } catch (e) {
      emit(state.copyWith(
        projectsProcessingState: ProjectsProcessingState.error(e.toString()),
      ));
    }
  }

  FutureOr<void> _onSyncProjects(
    _SyncProjects event,
    Emitter<ProjectsState> emit,
  ) async {
    final valid = <ProjectModel>[];
    for (final project in event.projects) {
      final projectPath = p.join(project.path, project.name);
      if (Directory(projectPath).existsSync()) {
        valid.add(project);
      } else {
        await _dbService.isar.writeTxn(() async {
          await _dbService.isar.projectModels.delete(project.id);
        });
      }
    }
    if (valid.isEmpty) {
      emit(state.copyWith(
        projectsProcessingState: ProjectsProcessingState.empty(),
        projects: [],
      ));
      return;
    }
    emit(state.copyWith(
      projectsProcessingState: ProjectsProcessingState.success(),
      projects: valid,
    ));
  }

  FutureOr<void> _onDeleteProject(
    _DeleteProject event,
    Emitter<ProjectsState> emit,
  ) async {
    try {
      final project = event.project;
      final projectPath = p.join(project.path, project.name);
      final dir = Directory(projectPath);
      if (await dir.exists()) {
        await dir.delete(recursive: true);
      }
      await _dbService.isar.writeTxn(() async {
        await _dbService.isar.projectModels.delete(project.id);
      });
    } catch (e) {
      emit(state.copyWith(
        projectsProcessingState: ProjectsProcessingState.error(e.toString()),
      ));
    }
  }

  @override
  Future<void> close() {
    _projectsSubscription?.cancel();
    return super.close();
  }
}

