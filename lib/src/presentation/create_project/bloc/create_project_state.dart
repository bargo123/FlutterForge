part of 'create_project_bloc.dart';

  @freezed
  class CreateProjectState with _$CreateProjectState {
    const factory CreateProjectState({CreateProjectProcessingState? createProjectProcessingState}) = _CreateProjectState;
  }


  @freezed
  class CreateProjectProcessingState with _$CreateProjectProcessingState {
    const factory CreateProjectProcessingState.loading() = _Loading;
    const factory CreateProjectProcessingState.success() = _Success;
    const factory CreateProjectProcessingState.error(String message) = _Error;
  }
