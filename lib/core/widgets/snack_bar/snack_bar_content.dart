import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/constants/theme/snack_bar_styles.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/snack_bar_type.dart';
import 'package:flutter/material.dart';

class SnackBarContent extends StatelessWidget {
  final String message;
  final String? title;
  final SnackBarType type;

  const SnackBarContent({
    super.key,
    required this.message,
    required this.type,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = SnackBarStyles.backgroundColor(type);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(SnackBarStyles.horizontalPadding),
        vertical: SizeConfig.h(SnackBarStyles.verticalPadding),
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(
          SizeConfig.w(SnackBarStyles.borderRadius),
        ),
        boxShadow: [
          BoxShadow(
            color: bgColor.withValues(alpha: SnackBarStyles.shadowOpacity),
            blurRadius: SizeConfig.w(SnackBarStyles.shadowBlurRadius),
            offset: Offset(0, SizeConfig.h(4)),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            SnackBarStyles.icon(type),
            color: Colors.white,
            size: SizeConfig.w(SnackBarStyles.iconSize),
          ),
          SizedBox(width: SizeConfig.w(SnackBarStyles.iconTextSpacing)),
          Expanded(
            child: _MessageColumn(title: title, message: message),
          ),
        ],
      ),
    );
  }
}

class _MessageColumn extends StatelessWidget {
  final String? title;
  final String message;

  const _MessageColumn({required this.title, required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null) ...[
          Text(
            title!,
            style: CustomFont.cairoBold(
              fontSize: SizeConfig.h(15),
              color: Colors.white,
            ),
          ),
          SizedBox(height: SizeConfig.h(SnackBarStyles.titleMessageSpacing)),
        ],
        Text(
          message,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: CustomFont.cairoMedium(
            fontSize: SizeConfig.h(13),
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
