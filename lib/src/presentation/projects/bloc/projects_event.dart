part of 'projects_bloc.dart';

@freezed
class ProjectsEvent with _$ProjectsEvent {
  const factory ProjectsEvent.getProjects() = _GetProjects;
  const factory ProjectsEvent.syncProjects(
    List<ProjectModel> projects,
  ) = _SyncProjects;
  const factory ProjectsEvent.deleteProject(ProjectModel project) =
      _DeleteProject;
}