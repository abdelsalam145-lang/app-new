import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/submit_order_review_params.dart';

abstract class OrderDetailsRepository {
  Future<OrderDetailsEntity> getOrderDetails(int orderId);
  Future<void> cancelOrder(int orderId, {String? reason});
  Future<String> submitReview(SubmitOrderReviewParams params);
}
