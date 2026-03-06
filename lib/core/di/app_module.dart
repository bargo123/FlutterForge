import 'package:ai_flutter_generator/core/services/db_service.dart';
import 'package:ai_flutter_generator/core/services/flutter_runner_service.dart';
import 'package:ai_flutter_generator/core/services/ollama_runner_service.dart';
import 'package:ai_flutter_generator/core/utils/template_copier.dart';
import 'package:ai_flutter_generator/src/presentation/create_project/bloc/create_project_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/development/bloc/development_bloc.dart';
import 'package:ai_flutter_generator/src/presentation/projects/bloc/projects_bloc.dart';
import 'package:get_it/get_it.dart';

/// Central module where all dependencies are registered.
/// Use [configure] to initialize GetIt with all dependencies.
class AppModule {
  AppModule._();
  static void configure(GetIt getIt) {
    getIt.registerLazySingleton<TemplateCopier>(() => TemplateCopier());
    getIt.registerLazySingleton<DbService>(() => DbService());
    getIt.registerLazySingleton<FlutterRunnerService>(
      () => FlutterRunnerService(),
    );
    getIt.registerLazySingleton<OllamaRunnerService>(
      () => OllamaRunnerService(),
    );
    getIt.registerFactory<CreateProjectBloc>((
    ) => CreateProjectBloc(templateCopier: getIt<TemplateCopier>(), dbService: getIt<DbService>()));
    getIt.registerFactory<ProjectsBloc>((
    ) => ProjectsBloc(dbService: getIt<DbService>()));
    getIt.registerFactory<DevelopmentBloc>(
      () => DevelopmentBloc(
        flutterRunnerService: getIt<FlutterRunnerService>(),
        ollamaRunnerService: getIt<OllamaRunnerService>(),
      ),
    );
  }
}
