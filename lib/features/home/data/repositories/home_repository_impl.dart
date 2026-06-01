import 'package:asemaa_elkoon/features/home/data/datasources/home_remote_data_source.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/home_data_entity.dart';
import 'package:asemaa_elkoon/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource _remoteDataSource;

  HomeRepositoryImpl({required HomeRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  @override
  Future<HomeDataEntity> getHomeData() => _remoteDataSource.getHomeData();
}
