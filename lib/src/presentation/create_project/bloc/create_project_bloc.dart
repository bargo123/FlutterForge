import 'dart:async';

import 'package:ai_flutter_generator/core/services/db_service.dart';
import 'package:ai_flutter_generator/core/utils/template_copier.dart';
import 'package:ai_flutter_generator/src/data/models/db/project_model.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_project_event.dart';
part 'create_project_state.dart';
part 'create_project_bloc.freezed.dart';

class CreateProjectBloc extends Bloc<CreateProjectEvent, CreateProjectState> {
  final TemplateCopier _templateCopier;
  final DbService _dbService;
  
  CreateProjectBloc({required TemplateCopier templateCopier, required DbService dbService}) : _templateCopier = templateCopier, _dbService = dbService, super(CreateProjectState()) {
    on<_CreateProject>(_onCreateProject);
  }

  FutureOr<void> _onCreateProject(_CreateProject event, Emitter<CreateProjectState> emit) async {
    try {
      emit(state.copyWith(createProjectProcessingState: CreateProjectProcessingState.loading()));
      final projectModel = ProjectModel()..name = event.projectName..path = event.projectPath;
      await _templateCopier.createProject(event.projectName, event.projectPath);
      await _dbService.isar.writeTxn(() async {
        await _dbService.isar.projectModels.put(projectModel);
      });
        emit(state.copyWith(createProjectProcessingState: CreateProjectProcessingState.success()));
    } catch (e) {
      
      emit(state.copyWith(createProjectProcessingState: CreateProjectProcessingState.error(e.toString())));
    }
  }
}
