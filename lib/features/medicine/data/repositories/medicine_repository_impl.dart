import '../../domain/entities/medicine_entity.dart';
import '../../domain/repositories/medicine_repository.dart';
import '../datasources/medicine_local_data_source.dart';

class MedicineRepositoryImpl implements MedicineRepository {
  final MedicineLocalDataSource _localDataSource;

  const MedicineRepositoryImpl(this._localDataSource);

  @override
  List<MedicineEntity> getAll() => _localDataSource.getAll();

  @override
  void add(MedicineEntity medicine) => _localDataSource.add(medicine);

  @override
  void update(MedicineEntity medicine) => _localDataSource.update(medicine);
}
