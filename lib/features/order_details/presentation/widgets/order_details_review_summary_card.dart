import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_review_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_title.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_review_stars.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class OrderDetailsReviewSummaryCard extends StatelessWidget {
  final OrderReviewEntity review;
  final String? title;

  const OrderDetailsReviewSummaryCard({
    super.key,
    required this.review,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return OrderDetailsSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderDetailsSectionTitle(
            title: title ?? loc.order_review_summary_title,
          ),
          SizedBox(height: SizeConfig.h(12)),
          Center(
            child: OrderReviewStars(
              rating: review.rate,
              size: SizeConfig.w(26),
            ),
          ),
          SizedBox(height: SizeConfig.h(16)),
          Text(
            review.normalizedComment ?? loc.order_review_no_comment,
            style: CustomFont.cairoRegular(
              fontSize: SizeConfig.h(14),
              color: const Color(0xFF334155),
            ),
          ),
        ],
      ),
    );
  }
}
