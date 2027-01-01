import '../entities/medicine_entity.dart';

abstract interface class MedicineRepository {
  List<MedicineEntity> getAll();

  void add(MedicineEntity medicine);

  void update(MedicineEntity medicine);
}
