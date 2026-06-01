import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/home/data/models/home_data_model.dart';
import 'package:dio/dio.dart';

abstract class HomeRemoteDataSource {
  Future<HomeDataModel> getHomeData();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  @override
  Future<HomeDataModel> getHomeData() async {
    try {
      final response = await DioClient.instance.get(ApiEndpoints.homeData);
      return HomeDataModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw AppException.fromDio(e, fallbackKey: AppErrorMessageKey.homeLoad);
    }
  }
}
