import 'package:get_it/get_it.dart';

import '../core/providers/theme_provider.dart';
import '../features/medicine/medicine_di.dart';

final di = GetIt.instance;

void initializeDependencies() {
  di.registerLazySingleton<ThemeProvider>(ThemeProvider.new);
  MedicineDi().init(di);
}
