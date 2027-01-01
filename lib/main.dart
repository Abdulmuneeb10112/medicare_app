import 'package:flutter/material.dart';

import 'app/injection_container.dart';
import 'app/medicare_app.dart';
import 'features/medicine/domain/services/medicine_alarm_scheduler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initializeDependencies();
  await di<MedicineAlarmScheduler>().initialize();
  runApp(const MediCareApp());
}
