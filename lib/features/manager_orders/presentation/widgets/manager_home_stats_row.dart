import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class ManagerHomeStatsRow extends StatelessWidget {
  final List<ManagerOrderEntity> orders;

  const ManagerHomeStatsRow({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final cards = <_ManagerHomeStatData>[
      _ManagerHomeStatData(
        label: loc.all_filter,
        count: orders.length,
        color: AppColors.primaryColor,
        backgroundColor: AppColors.babyblue,
      ),
      _ManagerHomeStatData(
        label: loc.under_review,
        count: orders
            .where((order) => order.status == OrderStatus.pending)
            .length,
        color: AppColors.statusPending,
        backgroundColor: AppColors.statusPendingBg,
      ),
      _ManagerHomeStatData(
        label: loc.not_complete,
        count: orders
            .where(
              (order) =>
                  order.status == OrderStatus.notComplete ||
                  order.status == OrderStatus.needSpareParts,
            )
            .length,
        color: AppColors.statusNotComplete,
        backgroundColor: AppColors.statusNotCompleteBg,
      ),
      _ManagerHomeStatData(
        label: loc.rejected,
        count: orders
            .where((order) => order.status == OrderStatus.rejected)
            .length,
        color: AppColors.statusRejected,
        backgroundColor: AppColors.statusRejectedBg,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cards.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: SizeConfig.h(10),
        crossAxisSpacing: SizeConfig.w(10),
        childAspectRatio: 1.9,
      ),
      itemBuilder: (context, index) {
        final item = cards[index];
        return _ManagerHomeStatCard(
          label: item.label,
          count: item.count,
          color: item.color,
          backgroundColor: item.backgroundColor,
        );
      },
    );
  }
}

class _ManagerHomeStatData {
  final String label;
  final int count;
  final Color color;
  final Color backgroundColor;

  const _ManagerHomeStatData({
    required this.label,
    required this.count,
    required this.color,
    required this.backgroundColor,
  });
}

class _ManagerHomeStatCard extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  final Color backgroundColor;

  const _ManagerHomeStatCard({
    required this.label,
    required this.count,
    required this.color,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(12),
        vertical: SizeConfig.h(14),
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(SizeConfig.w(14)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$count',
            style: CustomFont.cairoBold(
              fontSize: SizeConfig.h(22),
              color: color,
            ),
          ),
          SizedBox(height: SizeConfig.h(4)),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: CustomFont.cairoRegular(
              fontSize: SizeConfig.h(12),
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
