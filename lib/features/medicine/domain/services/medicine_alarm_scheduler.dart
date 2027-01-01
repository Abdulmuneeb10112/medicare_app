import '../entities/medicine_entity.dart';

abstract interface class MedicineAlarmScheduler {
  Future<void> initialize();

  Future<void> schedule(MedicineEntity medicine);

  Future<void> cancel(MedicineEntity medicine);

  Future<void> showTestNotification();
}

class MedicineAlarmException implements Exception {
  const MedicineAlarmException(this.message);

  final String message;

  @override
  String toString() => message;
}

class MedicineAlarmPermissionException extends MedicineAlarmException {
  const MedicineAlarmPermissionException(super.message);
}
