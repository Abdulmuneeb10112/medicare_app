import 'package:flutter/foundation.dart';

import '../../domain/entities/medicine_entity.dart';
import '../../domain/usecases/add_medicine_usecase.dart';
import '../../domain/usecases/get_all_medicines_usecase.dart';
import '../../domain/usecases/update_alarm_usecase.dart';
import '../../domain/services/medicine_alarm_scheduler.dart';

class MedicineProvider extends ChangeNotifier {
  final GetAllMedicinesUseCase _getAllMedicines;
  final AddMedicineUseCase _addMedicine;
  final UpdateAlarmUseCase _updateAlarm;
  final MedicineAlarmScheduler _alarmScheduler;
  List<MedicineEntity> _medicines = const [];

  MedicineProvider(
    this._getAllMedicines,
    this._addMedicine,
    this._updateAlarm,
    this._alarmScheduler,
  ) {
    _medicines = _getAllMedicines();
  }

  List<MedicineEntity> get medicines => List.unmodifiable(_medicines);

  Future<void> addMedicine(MedicineEntity medicine) async {
    if (medicine.alarmEnabled) await _alarmScheduler.schedule(medicine);
    _addMedicine(medicine);
    _medicines = _getAllMedicines();
    notifyListeners();
  }

  Future<void> setAlarm(MedicineEntity medicine, bool enabled) async {
    final updated = medicine.copyWith(alarmEnabled: enabled);
    if (enabled) {
      await _alarmScheduler.schedule(updated);
    } else {
      await _alarmScheduler.cancel(medicine);
    }
    _updateAlarm(updated);
    _medicines = _getAllMedicines();
    notifyListeners();
  }

  Future<void> showTestAlarm() => _alarmScheduler.showTestNotification();
}
