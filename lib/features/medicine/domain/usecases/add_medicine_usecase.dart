import '../entities/medicine_entity.dart';
import '../repositories/medicine_repository.dart';

class AddMedicineUseCase {
  final MedicineRepository _repository;

  const AddMedicineUseCase(this._repository);

  void call(MedicineEntity medicine) => _repository.add(medicine);
}
