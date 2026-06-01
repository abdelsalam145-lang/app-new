import 'package:asemaa_elkoon/features/home/domain/entities/home_data_entity.dart';

abstract class HomeRepository {
  Future<HomeDataEntity> getHomeData();
}
