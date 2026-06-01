import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/cupertino.dart';

class CardAddressRow extends StatelessWidget {
  final String address;

  const CardAddressRow({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: SizeConfig.h(2)),
          child: Icon(
            CupertinoIcons.location_solid,
            size: SizeConfig.w(12),
            color: AppColors.mutedTextColor.withValues(alpha: 0.65),
          ),
        ),
        SizedBox(width: SizeConfig.w(5)),
        Expanded(
          child: Text(
            address,
            style: CustomFont.cairoRegular(
              fontSize: SizeConfig.h(12),
              color: AppColors.mutedTextColor,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
