import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_title.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_review_bottom_sheet.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class OrderDetailsReviewPendingCard extends StatelessWidget {
  final Future<bool> Function(int rate, String comment)? onSubmitReview;

  const OrderDetailsReviewPendingCard({
    super.key,
    required this.onSubmitReview,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return OrderDetailsSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderDetailsSectionTitle(title: loc.order_review_pending_title),
          SizedBox(height: SizeConfig.h(8)),
          Text(
            loc.order_review_description,
            style: CustomFont.cairoRegular(
              fontSize: SizeConfig.h(14),
              color: AppColors.mutedTextColor,
            ),
          ),
          SizedBox(height: SizeConfig.h(18)),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSubmitReview == null
                  ? null
                  : () => showOrderReviewBottomSheet(
                      context: context,
                      onSubmit: onSubmitReview!,
                    ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                elevation: 0,
                minimumSize: Size.fromHeight(SizeConfig.h(52)),
                shape: AppButtonStyles.roundedShape(),
              ),
              child: Text(
                loc.order_review_open_cta,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(15),
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
