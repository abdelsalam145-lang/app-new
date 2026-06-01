import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/backend_image_url.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/app_remote_image.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/utils/order_details_status_ui.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OrderHeaderCard extends StatelessWidget {
  final OrderDetailsEntity order;
  final String Function(OrderDetailsStatus status, AppLocalizations loc)?
  statusLabelBuilder;

  const OrderHeaderCard({
    super.key,
    required this.order,
    this.statusLabelBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final ui = order.status.uiModel;
    return OrderDetailsSectionCard(
      child: Row(
        children: [
          _CategoryIcon(imageUrl: order.category.image),
          SizedBox(width: SizeConfig.w(14)),
          Expanded(
            child: Text(
              order.categoryName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(18),
                color: Colors.black87,
              ),
            ),
          ),
          SizedBox(width: SizeConfig.w(12)),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.w(12),
              vertical: SizeConfig.h(8),
            ),
            decoration: BoxDecoration(
              color: ui.backgroundColor,
              borderRadius: BorderRadius.circular(SizeConfig.w(999)),
            ),
            child: Text(
              statusLabelBuilder?.call(order.status, loc) ??
                  order.status.badgeLabel(loc),
              style: CustomFont.cairoBold(
                color: ui.foregroundColor,
                fontSize: SizeConfig.h(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  final String? imageUrl;

  const _CategoryIcon({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final resolvedImageUrl = resolveBackendImageUrl(imageUrl);
    final hasImage = resolvedImageUrl.isNotEmpty;

    return Container(
      width: SizeConfig.w(60),
      height: SizeConfig.w(60),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(18)),
        border: Border.all(color: AppColors.cardBorderColor),
      ),
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      child: hasImage
          ? _buildImage(resolvedImageUrl)
          : Icon(
              CupertinoIcons.wrench_fill,
              color: AppColors.primaryColor,
              size: SizeConfig.w(26),
            ),
    );
  }

  Widget _buildImage(String url) {
    return AppRemoteImage(
      imageUrl: url,
      width: SizeConfig.w(60),
      height: SizeConfig.w(60),
      fit: BoxFit.cover,
      errorWidget: Icon(
        CupertinoIcons.wrench_fill,
        color: AppColors.primaryColor,
        size: SizeConfig.w(26),
      ),
      placeholder: SizedBox(
        width: SizeConfig.w(24),
        height: SizeConfig.w(24),
        child: const CircularProgressIndicator(strokeWidth: 2),
      ),
    );
  }
}
