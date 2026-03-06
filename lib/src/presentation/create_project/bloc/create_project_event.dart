part of 'create_project_bloc.dart';

@freezed
class CreateProjectEvent with _$CreateProjectEvent {
  const factory CreateProjectEvent.started() = _Started;
  const factory CreateProjectEvent.createProject(String projectName, String projectPath) = _CreateProject;
}