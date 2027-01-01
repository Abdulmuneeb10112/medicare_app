import 'package:get_it/get_it.dart';

import 'data/datasources/medicine_local_data_source.dart';
import 'data/repositories/medicine_repository_impl.dart';
import 'data/services/local_medicine_alarm_scheduler.dart';
import 'domain/repositories/medicine_repository.dart';
import 'domain/services/medicine_alarm_scheduler.dart';
import 'domain/usecases/add_medicine_usecase.dart';
import 'domain/usecases/get_all_medicines_usecase.dart';
import 'domain/usecases/update_alarm_usecase.dart';
import 'presentation/providers/medicine_provider.dart';

class MedicineDi {
  void init(GetIt di) {
    di.registerLazySingleton<MedicineAlarmScheduler>(
      LocalMedicineAlarmScheduler.new,
    );
    di.registerLazySingleton<MedicineLocalDataSource>(
      InMemoryMedicineLocalDataSource.new,
    );
    di.registerLazySingleton<MedicineRepository>(
      () => MedicineRepositoryImpl(di<MedicineLocalDataSource>()),
    );
    di.registerLazySingleton(
      () => GetAllMedicinesUseCase(di<MedicineRepository>()),
    );
    di.registerLazySingleton(
      () => AddMedicineUseCase(di<MedicineRepository>()),
    );
    di.registerLazySingleton(
      () => UpdateAlarmUseCase(di<MedicineRepository>()),
    );
    di.registerFactory(
      () => MedicineProvider(
        di<GetAllMedicinesUseCase>(),
        di<AddMedicineUseCase>(),
        di<UpdateAlarmUseCase>(),
        di<MedicineAlarmScheduler>(),
      ),
    );
  }
}
