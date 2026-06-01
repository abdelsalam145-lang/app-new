import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/request_card_widgets/request_card_icon_label.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RequestCardFooterRow extends StatelessWidget {
  final OrderEntity order;
  final AppLocalizations loc;

  const RequestCardFooterRow({
    super.key,
    required this.order,
    required this.loc,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RequestCardIconLabel(
          icon: SvgPicture.asset(
            'assets/icons/calender.svg',
            width: SizeConfig.w(14),
            height: SizeConfig.h(14),
            colorFilter: const ColorFilter.mode(
              AppColors.mutedTextColor,
              BlendMode.srcIn,
            ),
          ),
          label: _timeAgo(order.createdAt, loc),
          color: AppColors.mutedTextColor,
        ),
        if (order.floorNumber != null)
          RequestCardIconLabel(
            icon: Icon(
              Icons.swap_vert_rounded,
              size: SizeConfig.w(15),
              color: AppColors.mutedTextColor,
            ),
            label: '${loc.floor_label} ${order.floorNumber}',
            color: AppColors.mutedTextColor,
          ),
      ],
    );
  }

  String _timeAgo(DateTime? date, AppLocalizations loc) {
    if (date == null) return '-';
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return loc.time_just_now;
    if (diff.inMinutes < 60) return loc.time_minutes_ago(diff.inMinutes);
    if (diff.inHours < 24) return loc.time_hours_ago(diff.inHours);
    if (diff.inDays < 7) return loc.time_days_ago(diff.inDays);
    return '${date.day}/${date.month}/${date.year}';
  }
}
