import 'package:asemaa_elkoon/features/order_details/domain/entities/order_review_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_review_pending_card.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_review_summary_card.dart';
import 'package:flutter/material.dart';

class OrderDetailsReviewSection extends StatelessWidget {
  final OrderReviewEntity? review;
  final Future<bool> Function(int rate, String comment)? onSubmitReview;
  final String? reviewSummaryTitle;

  const OrderDetailsReviewSection({
    super.key,
    required this.review,
    required this.onSubmitReview,
    this.reviewSummaryTitle,
  });

  @override
  Widget build(BuildContext context) {
    return review == null
        ? OrderDetailsReviewPendingCard(onSubmitReview: onSubmitReview)
        : OrderDetailsReviewSummaryCard(
            review: review!,
            title: reviewSummaryTitle,
          );
  }
}
