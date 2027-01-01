import '../entities/medicine_entity.dart';
import '../repositories/medicine_repository.dart';

class UpdateAlarmUseCase {
  final MedicineRepository _repository;

  const UpdateAlarmUseCase(this._repository);

  void call(MedicineEntity medicine) => _repository.update(medicine);
}
