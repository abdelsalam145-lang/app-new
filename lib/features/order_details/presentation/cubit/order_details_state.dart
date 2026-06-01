import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:equatable/equatable.dart';

enum OrderDetailsReviewStatus { initial, submitting, success, failure }

sealed class OrderDetailsState extends Equatable {
  const OrderDetailsState();

  @override
  List<Object?> get props => [];
}

class OrderDetailsLoading extends OrderDetailsState {
  const OrderDetailsLoading();
}

class OrderDetailsLoaded extends OrderDetailsState {
  final OrderDetailsEntity order;
  final bool isCancelling;
  final OrderDetailsReviewStatus reviewStatus;
  final String? reviewMessage;
  final String? cancellationErrorMessage;

  const OrderDetailsLoaded({
    required this.order,
    this.isCancelling = false,
    this.reviewStatus = OrderDetailsReviewStatus.initial,
    this.reviewMessage,
    this.cancellationErrorMessage,
  });

  bool get isSubmittingReview =>
      reviewStatus == OrderDetailsReviewStatus.submitting;

  OrderDetailsLoaded copyWith({
    OrderDetailsEntity? order,
    bool? isCancelling,
    OrderDetailsReviewStatus? reviewStatus,
    String? reviewMessage,
    bool clearReviewMessage = false,
    String? cancellationErrorMessage,
    bool clearCancellationErrorMessage = false,
  }) {
    return OrderDetailsLoaded(
      order: order ?? this.order,
      isCancelling: isCancelling ?? this.isCancelling,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      reviewMessage: clearReviewMessage
          ? null
          : reviewMessage ?? this.reviewMessage,
      cancellationErrorMessage: clearCancellationErrorMessage
          ? null
          : cancellationErrorMessage ?? this.cancellationErrorMessage,
    );
  }

  @override
  List<Object?> get props => [
    order,
    isCancelling,
    reviewStatus,
    reviewMessage,
    cancellationErrorMessage,
  ];
}

class OrderDetailsError extends OrderDetailsState {
  final String message;
  final bool canRetry;

  const OrderDetailsError({required this.message, this.canRetry = true});

  @override
  List<Object?> get props => [message, canRetry];
}
