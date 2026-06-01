import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_message_section.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class OrderDetailsOutcomeMessagesSection extends StatelessWidget {
  final OrderDetailsEntity order;
  final bool showRejectionReason;

  const OrderDetailsOutcomeMessagesSection({
    super.key,
    required this.order,
    required this.showRejectionReason,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final children = <Widget>[];

    if (showRejectionReason && _hasText(order.reasonRejected)) {
      children.add(
        OrderDetailsMessageSection(
          title: loc.manager_rejection_reason,
          message: order.reasonRejected!,
          backgroundColor: AppColors.statusRejectedBg,
          accentColor: AppColors.statusRejected,
        ),
      );
    }

    if (_hasText(order.reasonNotComplete)) {
      if (children.isNotEmpty) {
        children.add(SizedBox(height: SizeConfig.h(12)));
      }
      children.add(
        OrderDetailsMessageSection(
          title: loc.manager_not_completed_reason,
          message: order.reasonNotComplete!,
          backgroundColor: AppColors.statusNotCompleteBg,
          accentColor: AppColors.statusNotComplete,
        ),
      );
    }

    if (_hasText(order.reasonCancelled)) {
      if (children.isNotEmpty) {
        children.add(SizedBox(height: SizeConfig.h(12)));
      }
      children.add(
        OrderDetailsMessageSection(
          title: loc.order_details_cancellation_reason,
          message: order.reasonCancelled!,
          backgroundColor: AppColors.statusCancelledBg,
          accentColor: AppColors.statusCancelled,
        ),
      );
    }

    if (_hasText(order.spareParts)) {
      if (children.isNotEmpty) {
        children.add(SizedBox(height: SizeConfig.h(12)));
      }
      children.add(
        OrderDetailsMessageSection(
          title: loc.order_details_spare_parts_title,
          message: order.spareParts!,
          backgroundColor: AppColors.statusNeedSparePartsBg,
          accentColor: AppColors.statusNeedSpareParts,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  bool _hasText(String? value) => value?.trim().isNotEmpty ?? false;
}
