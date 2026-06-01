import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class TechnicianHomeStatsRow extends StatelessWidget {
  final List<TechnicianOrderEntity> orders;

  const TechnicianHomeStatsRow({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final cards = <_TechnicianHomeStatData>[
      _TechnicianHomeStatData(
        label: loc.all_filter,
        count: orders.length,
        color: AppColors.primaryColor,
        backgroundColor: AppColors.babyblue,
      ),
      _TechnicianHomeStatData(
        label: loc.status_new,
        count: orders
            .where((order) => order.status == TechnicianOrderStatus.assigned)
            .length,
        color: AppColors.statusAssigned,
        backgroundColor: AppColors.statusAssignedBg,
      ),
      _TechnicianHomeStatData(
        label: loc.in_progress,
        count: orders
            .where((order) => order.status == TechnicianOrderStatus.inProgress)
            .length,
        color: AppColors.statusInProgress,
        backgroundColor: AppColors.statusInProgressBg,
      ),
      _TechnicianHomeStatData(
        label: loc.completed,
        count: orders
            .where((order) => order.status == TechnicianOrderStatus.complete)
            .length,
        color: AppColors.statusComplete,
        backgroundColor: AppColors.statusCompleteBg,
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
        return _TechnicianHomeStatCard(
          label: item.label,
          count: item.count,
          color: item.color,
          backgroundColor: item.backgroundColor,
        );
      },
    );
  }
}

class _TechnicianHomeStatData {
  final String label;
  final int count;
  final Color color;
  final Color backgroundColor;

  const _TechnicianHomeStatData({
    required this.label,
    required this.count,
    required this.color,
    required this.backgroundColor,
  });
}

class _TechnicianHomeStatCard extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  final Color backgroundColor;

  const _TechnicianHomeStatCard({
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
