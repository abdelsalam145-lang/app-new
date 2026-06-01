import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/utils/order_status_ext.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/request_card_widgets/request_card_category_icon.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/request_card_widgets/request_card_footer_row.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/request_card_widgets/request_card_status_badge.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class RequestCard extends StatelessWidget {
  final OrderEntity order;
  final VoidCallback? onTap;
  final String Function(OrderStatus status, AppLocalizations loc)?
  statusLabelBuilder;

  const RequestCard({
    super.key,
    required this.order,
    this.onTap,
    this.statusLabelBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(16)),
        border: Border.all(color: order.status.colors.$1),
        boxShadow: [
          BoxShadow(
            color: order.status.colors.$1.withValues(alpha: 0.35),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(SizeConfig.w(16)),
          child: Padding(
            padding: EdgeInsets.all(SizeConfig.w(14)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RequestCardCategoryIcon(
                  category: order.category,
                  imageUrl: order.categoryImage,
                ),
                SizedBox(width: SizeConfig.w(12)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              '${loc.order_number} #${order.id}',
                              style: CustomFont.cairoBold(
                                fontSize: SizeConfig.h(14),
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          SizedBox(width: SizeConfig.w(8)),
                          RequestCardStatusBadge(
                            status: order.status,
                            loc: loc,
                            labelBuilder: statusLabelBuilder,
                          ),
                        ],
                      ),
                      SizedBox(height: SizeConfig.h(4)),
                      Text(
                        order.category,
                        style: CustomFont.cairoMedium(
                          fontSize: SizeConfig.h(13),
                          color: AppColors.mutedTextColor,
                        ),
                      ),
                      if (order.elevatorName != null) ...[
                        SizedBox(height: SizeConfig.h(2)),
                        Text(
                          order.elevatorName!,
                          style: CustomFont.cairoRegular(
                            fontSize: SizeConfig.h(12),
                            color: AppColors.mutedTextColor,
                          ),
                        ),
                      ],
                      SizedBox(height: SizeConfig.h(10)),
                      RequestCardFooterRow(order: order, loc: loc),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
