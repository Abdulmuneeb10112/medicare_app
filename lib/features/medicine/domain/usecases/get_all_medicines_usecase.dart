import '../entities/medicine_entity.dart';
import '../repositories/medicine_repository.dart';

class GetAllMedicinesUseCase {
  final MedicineRepository _repository;

  const GetAllMedicinesUseCase(this._repository);

  List<MedicineEntity> call() => _repository.getAll();
}
