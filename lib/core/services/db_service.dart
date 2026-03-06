import 'package:ai_flutter_generator/src/data/models/db/project_model.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

class DbService {
   late Isar isar;
   Future<void> init() async {
      isar = await Isar.open(
      [ProjectModelSchema],
      directory: await getApplicationDocumentsDirectory().then((d) => d.path),
    );
  }
}