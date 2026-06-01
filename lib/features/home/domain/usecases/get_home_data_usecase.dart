import 'package:asemaa_elkoon/features/home/domain/entities/home_data_entity.dart';
import 'package:asemaa_elkoon/features/home/domain/repositories/home_repository.dart';

class GetHomeDataUseCase {
  final HomeRepository _repository;

  GetHomeDataUseCase(this._repository);

  Future<HomeDataEntity> call() => _repository.getHomeData();
}
