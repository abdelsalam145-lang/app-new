import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_cubit.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_state.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/cancel_order_button.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/cancel_order_dialog.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_content.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_error_view.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_skeleton.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderDetailsScreen extends StatelessWidget {
  final int orderId;
  final bool showOutcomeMessages;
  final bool showExecutionPhotos;

  const OrderDetailsScreen({
    super.key,
    required this.orderId,
    this.showOutcomeMessages = false,
    this.showExecutionPhotos = false,
  });

  static Route<void> route({
    required int orderId,
    bool showOutcomeMessages = false,
    bool showExecutionPhotos = false,
  }) {
    return MaterialPageRoute<void>(
      builder: (_) => BlocProvider(
        create: (_) => di.sl<OrderDetailsCubit>()..fetchOrderDetails(orderId),
        child: OrderDetailsScreen(
          orderId: orderId,
          showOutcomeMessages: showOutcomeMessages,
          showExecutionPhotos: showExecutionPhotos,
        ),
      ),
    );
  }

  Future<void> _handleCancelTap(
    BuildContext context,
    AppLocalizations loc,
  ) async {
    final reason = await showCancelOrderDialog(context, loc);
    if (reason == null || !context.mounted) return;
    context.read<OrderDetailsCubit>().cancelOrder(
      orderId,
      reason: reason.isEmpty ? null : reason,
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: Text(
          loc.order_details_title,
          style: CustomFont.cairoBold(
            color: AppColors.primaryColor,
            fontSize: SizeConfig.h(18),
          ),
        ),
        onBackPressed: () => Navigator.of(context).maybePop(),
      ),
      body: BlocConsumer<OrderDetailsCubit, OrderDetailsState>(
        listenWhen: _shouldListenToState,
        listener: (context, state) {
          if (state is! OrderDetailsLoaded) return;

          final cancellationError = state.cancellationErrorMessage;
          if (cancellationError != null) {
            AppSnackBar.error(context, cancellationError);
          }

          final reviewMessage = state.reviewMessage;
          if (reviewMessage == null) return;

          if (state.reviewStatus == OrderDetailsReviewStatus.success) {
            AppSnackBar.success(context, reviewMessage);
          } else if (state.reviewStatus == OrderDetailsReviewStatus.failure) {
            AppSnackBar.error(context, reviewMessage);
          }
        },
        builder: (context, state) {
          if (state is OrderDetailsLoading) {
            return const OrderDetailsSkeleton();
          }

          if (state is OrderDetailsError) {
            return OrderDetailsErrorView(
              message: state.message,
              showRetry: state.canRetry,
              onRetry: () =>
                  context.read<OrderDetailsCubit>().fetchOrderDetails(orderId),
            );
          }

          if (state is! OrderDetailsLoaded) {
            return const SizedBox.shrink();
          }

          return Stack(
            children: [
              OrderDetailsContent(
                order: state.order,
                showOutcomeMessages: showOutcomeMessages,
                showExecutionPhotos: showExecutionPhotos,
                allowElevatorNumberSelection: false,
                showReviewSection: true,
                review: state.order.review,
                onSubmitReview: (rate, comment) =>
                    context.read<OrderDetailsCubit>().submitReview(
                      orderId: orderId,
                      rate: rate,
                      comment: comment,
                    ),
                onRefresh: state.isCancelling
                    ? null
                    : () => context.read<OrderDetailsCubit>().fetchOrderDetails(
                        orderId,
                        showLoading: false,
                      ),
                cancelButton: state.order.isCancellable && !state.isCancelling
                    ? CancelOrderButton(
                        onPressed: () => _handleCancelTap(context, loc),
                      )
                    : null,
              ),
              if (state.isCancelling)
                const ColoredBox(
                  color: Color(0x40000000),
                  child: Center(child: CircularProgressIndicator()),
                ),
            ],
          );
        },
      ),
    );
  }

  bool _shouldListenToState(
    OrderDetailsState previous,
    OrderDetailsState current,
  ) {
    if (current is! OrderDetailsLoaded) return false;

    final previousLoaded = previous is OrderDetailsLoaded ? previous : null;

    final hasNewCancellationError =
        current.cancellationErrorMessage != null &&
        current.cancellationErrorMessage !=
            previousLoaded?.cancellationErrorMessage;

    final hasNewReviewResult =
        current.reviewMessage != null &&
        (current.reviewStatus == OrderDetailsReviewStatus.success ||
            current.reviewStatus == OrderDetailsReviewStatus.failure) &&
        (current.reviewStatus != previousLoaded?.reviewStatus ||
            current.reviewMessage != previousLoaded?.reviewMessage);

    return hasNewCancellationError || hasNewReviewResult;
  }
}
