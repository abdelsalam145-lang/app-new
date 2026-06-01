import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/phone_formatter.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_info_tile.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_section_card.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:flutter/material.dart';

class OrderTechnicianInfoCard extends StatelessWidget {
  final String name;
  final String? phone;
  final String? imageUrl;

  const OrderTechnicianInfoCard({
    super.key,
    required this.name,
    this.phone,
    this.imageUrl,
  });

  bool get _hasPhone => phone?.trim().isNotEmpty ?? false;
  bool get _hasImage => imageUrl?.trim().isNotEmpty ?? false;

  @override
  Widget build(BuildContext context) {
    final displayName = name.trim().isEmpty ? '-' : name.trim();
    final displayPhone = _hasPhone ? PhoneFormatter.display(phone!) : null;
    final phoneTextColor = AppColors.primaryColor.withValues(alpha: 0.72);

    return OrderDetailsSectionCard(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(18),
        vertical: SizeConfig.h(16),
      ),
      child: Row(
        children: [
          if (_hasImage) ...[
            ProfileAvatar(
              name: displayName,
              imageUrl: imageUrl,
              size: 56,
            ),
            SizedBox(width: SizeConfig.w(12)),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomFont.cairoBold(
                    fontSize: SizeConfig.h(14),
                    color: AppColors.onBackgroundColor,
                  ),
                ),
                if (_hasPhone) ...[
                  SizedBox(height: SizeConfig.h(4)),
                  Text(
                    displayPhone!,
                    textDirection: TextDirection.ltr,
                    style: CustomFont.cairoMedium(
                      fontSize: SizeConfig.h(12),
                      color: phoneTextColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: SizeConfig.w(14)),
          PhoneCallCircleButton(phone: displayPhone, size: 56),
        ],
      ),
    );
  }
}
