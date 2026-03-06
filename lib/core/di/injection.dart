import 'package:get_it/get_it.dart';

import 'app_module.dart';

final GetIt getIt = GetIt.instance;

void configureDependencies() {
  AppModule.configure(getIt);
}
