import 'package:asemaa_elkoon/features/order_details/domain/entities/submit_order_review_params.dart';
import 'package:asemaa_elkoon/features/order_details/domain/repositories/order_details_repository.dart';

class SubmitOrderReviewUseCase {
  final OrderDetailsRepository _repository;

  SubmitOrderReviewUseCase(this._repository);

  Future<String> call(SubmitOrderReviewParams params) {
    return _repository.submitReview(params);
  }
}
