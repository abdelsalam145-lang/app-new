import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_home_visible_orders.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_order_card.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class TechnicianHomeRecentOrdersSection extends StatelessWidget {
  final List<TechnicianOrderEntity> orders;
  final VoidCallback? onViewAll;
  final ValueChanged<TechnicianOrderEntity> onOrderTap;

  const TechnicianHomeRecentOrdersSection({
    super.key,
    required this.orders,
    required this.onOrderTap,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final recentOrders = _buildRecentOrders();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              loc.technician_latest_orders,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(17),
                color: AppColors.onSurfaceColor,
              ),
            ),
            if (orders.length > recentOrders.length && onViewAll != null)
              GestureDetector(
                onTap: onViewAll,
                child: Text(
                  loc.view_all,
                  style: CustomFont.cairoMedium(
                    fontSize: SizeConfig.h(13),
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: SizeConfig.h(14)),
        if (recentOrders.isEmpty)
          Center(
            child: Padding(
              padding: EdgeInsets.only(top: SizeConfig.h(24)),
              child: Text(
                loc.technician_no_orders,
                style: CustomFont.cairoMedium(
                  fontSize: SizeConfig.h(15),
                  color: AppColors.mutedTextColor,
                ),
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: recentOrders.length,
            separatorBuilder: (_, _) => SizedBox(height: SizeConfig.h(12)),
            itemBuilder: (_, index) {
              final order = recentOrders[index];
              return TechnicianOrderCard(
                order: order,
                onTap: () => onOrderTap(order),
              );
            },
          ),
      ],
    );
  }

  List<TechnicianOrderEntity> _buildRecentOrders() {
    final sortedOrders = [...orders]..sort(compareTechnicianOrders);
    return sortedOrders.take(3).toList();
  }
}
