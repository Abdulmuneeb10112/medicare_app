import '../../domain/entities/medicine_entity.dart';

abstract interface class MedicineLocalDataSource {
  List<MedicineEntity> getAll();

  void add(MedicineEntity medicine);

  void update(MedicineEntity medicine);
}

class InMemoryMedicineLocalDataSource implements MedicineLocalDataSource {
  final List<MedicineEntity> _medicines = [];

  @override
  List<MedicineEntity> getAll() => List.unmodifiable(_medicines);

  @override
  void add(MedicineEntity medicine) {
    _medicines.add(medicine);
  }

  @override
  void update(MedicineEntity medicine) {
    final index = _medicines.indexWhere((item) => item.id == medicine.id);
    if (index != -1) _medicines[index] = medicine;
  }
}
