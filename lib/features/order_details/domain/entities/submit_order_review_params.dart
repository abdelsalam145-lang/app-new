import 'package:equatable/equatable.dart';

class SubmitOrderReviewParams extends Equatable {
  final int orderId;
  final int rate;
  final String comment;

  const SubmitOrderReviewParams({
    required this.orderId,
    required this.rate,
    required this.comment,
  });

  @override
  List<Object?> get props => [orderId, rate, comment];
}
