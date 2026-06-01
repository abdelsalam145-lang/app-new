import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_review_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/submit_order_review_params.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/cancel_order_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/get_order_details_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/domain/usecases/submit_order_review_usecase.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  final GetOrderDetailsUseCase _getOrderDetails;
  final CancelOrderUseCase _cancelOrder;
  final SubmitOrderReviewUseCase _submitOrderReview;

  OrderDetailsCubit({
    required GetOrderDetailsUseCase getOrderDetails,
    required CancelOrderUseCase cancelOrder,
    required SubmitOrderReviewUseCase submitOrderReview,
  }) : _getOrderDetails = getOrderDetails,
       _cancelOrder = cancelOrder,
       _submitOrderReview = submitOrderReview,
       super(const OrderDetailsLoading());

  bool _canRetry(AppException exception) {
    return exception.statusCode != 403 && exception.statusCode != 404;
  }

  Future<void> fetchOrderDetails(int orderId, {bool showLoading = true}) async {
    if (isClosed) return;

    final previousState = state;
    final previousLoadedState = previousState is OrderDetailsLoaded
        ? previousState
        : null;

    if (showLoading || previousLoadedState == null) {
      emit(const OrderDetailsLoading());
    }

    try {
      final order = await _getOrderDetails(orderId);
      if (isClosed) return;

      emit(
        OrderDetailsLoaded(
          order: order,
          reviewStatus:
              previousLoadedState?.reviewStatus ??
              OrderDetailsReviewStatus.initial,
          reviewMessage: previousLoadedState?.reviewMessage,
        ),
      );
    } on AppException catch (e) {
      if (isClosed) return;
      emit(OrderDetailsError(message: e.message, canRetry: _canRetry(e)));
    } catch (_) {
      if (isClosed) return;
      emit(
        OrderDetailsError(
          message: AppErrorMessages.resolve(
            AppErrorMessageKey.orderDetailsLoad,
          ),
        ),
      );
    }
  }

  Future<void> cancelOrder(int orderId, {String? reason}) async {
    final current = _currentLoadedState;
    if (current == null || current.isCancelling || isClosed) return;

    emit(
      current.copyWith(isCancelling: true, clearCancellationErrorMessage: true),
    );

    try {
      await _cancelOrder(orderId, reason: reason);
      if (isClosed) return;
      await fetchOrderDetails(orderId, showLoading: false);
    } on AppException catch (e) {
      if (isClosed) return;
      emit(
        current.copyWith(
          isCancelling: false,
          cancellationErrorMessage: e.message,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        current.copyWith(
          isCancelling: false,
          cancellationErrorMessage: AppErrorMessages.resolve(
            AppErrorMessageKey.orderCancel,
          ),
        ),
      );
    }
  }

  Future<bool> submitReview({
    required int orderId,
    required int rate,
    required String comment,
  }) async {
    final current = _currentLoadedState;
    if (current == null || current.isSubmittingReview || isClosed) {
      return false;
    }

    emit(
      current.copyWith(
        reviewStatus: OrderDetailsReviewStatus.submitting,
        clearReviewMessage: true,
      ),
    );

    try {
      final message = await _submitOrderReview(
        SubmitOrderReviewParams(orderId: orderId, rate: rate, comment: comment),
      );
      if (isClosed) return false;

      final optimisticReview = OrderReviewEntity(
        id: current.order.review?.id,
        orderId: orderId,
        userId: current.order.userId,
        rate: rate,
        comment: comment.trim().isEmpty ? null : comment.trim(),
        createdAt: current.order.review?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
      );
      final resolvedOrder = await _resolveOrderAfterReviewSubmission(
        orderId: orderId,
        fallbackOrder: current.order.copyWith(review: optimisticReview),
      );
      if (isClosed) return false;

      emit(
        current.copyWith(
          order: resolvedOrder,
          reviewStatus: OrderDetailsReviewStatus.success,
          reviewMessage: message,
        ),
      );
      return true;
    } on AppException catch (e) {
      if (isClosed) return false;
      emit(
        current.copyWith(
          reviewStatus: OrderDetailsReviewStatus.failure,
          reviewMessage: e.message,
        ),
      );
      return false;
    } catch (_) {
      if (isClosed) return false;
      emit(
        current.copyWith(
          reviewStatus: OrderDetailsReviewStatus.failure,
          reviewMessage: AppErrorMessages.resolve(
            AppErrorMessageKey.orderReviewSubmit,
          ),
        ),
      );
      return false;
    }
  }

  OrderDetailsLoaded? get _currentLoadedState {
    final current = state;
    return current is OrderDetailsLoaded ? current : null;
  }

  Future<OrderDetailsEntity> _resolveOrderAfterReviewSubmission({
    required int orderId,
    required OrderDetailsEntity fallbackOrder,
  }) async {
    try {
      final refreshedOrder = await _getOrderDetails(orderId);
      if (refreshedOrder.hasReview) {
        return refreshedOrder;
      }
    } catch (_) {}

    return fallbackOrder;
  }
}
