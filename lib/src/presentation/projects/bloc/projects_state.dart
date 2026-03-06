part of 'projects_bloc.dart';

@freezed
class ProjectsState with _$ProjectsState {
  const factory ProjectsState({@Default(ProjectsProcessingState.loading()) ProjectsProcessingState projectsProcessingState, @Default([]) List<ProjectModel> projects}) = _ProjectsState;
  
}

@freezed
class ProjectsProcessingState with _$ProjectsProcessingState {
  const factory ProjectsProcessingState.loading() = _Loading;
  const factory ProjectsProcessingState.success() = _Success;
  const factory ProjectsProcessingState.error(String message) = _Error;
  const factory ProjectsProcessingState.empty() = _Empty;
}