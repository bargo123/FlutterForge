import 'package:isar/isar.dart';
part 'project_model.g.dart';

@collection
class ProjectModel {
  Id id = Isar.autoIncrement;
  String name = '';
  String path = '';
  DateTime createdAt = DateTime.now();
  DateTime updatedAt = DateTime.now();

  @override
  String toString() {
    return 'ProjectModel(id: $id, name: $name, path: $path, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}