import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/order_details/data/datasources/order_details_remote_data_source.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/submit_order_review_params.dart';
import 'package:asemaa_elkoon/features/order_details/domain/repositories/order_details_repository.dart';

class OrderDetailsRepositoryImpl implements OrderDetailsRepository {
  final OrderDetailsRemoteDataSource _remoteDataSource;

  OrderDetailsRepositoryImpl({
    required OrderDetailsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<void> cancelOrder(int orderId, {String? reason}) async {
    try {
      await _remoteDataSource.cancelOrder(orderId, reason: reason);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.orderCancel);
    }
  }

  @override
  Future<OrderDetailsEntity> getOrderDetails(int orderId) async {
    try {
      return await _remoteDataSource.getOrderDetails(orderId);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.orderDetailsLoad);
    }
  }

  @override
  Future<String> submitReview(SubmitOrderReviewParams params) async {
    try {
      return await _remoteDataSource.submitReview(params);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.localized(AppErrorMessageKey.orderReviewSubmit);
    }
  }
}
