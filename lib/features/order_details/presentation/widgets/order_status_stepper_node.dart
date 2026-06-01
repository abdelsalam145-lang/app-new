import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrderStatusStepperNode extends StatelessWidget {
  final String label;
  final String iconPath;
  final bool isCurrent;
  final bool isReached;
  final Color activeColor;
  final Color inactiveColor;
  final Color labelColor;
  final String? nodeText;

  const OrderStatusStepperNode({
    super.key,
    required this.label,
    required this.iconPath,
    required this.isCurrent,
    required this.isReached,
    required this.activeColor,
    required this.inactiveColor,
    required this.labelColor,
    this.nodeText,
  });

  @override
  Widget build(BuildContext context) {
    final circleColor = isReached ? activeColor : Colors.white;
    final circleBorderColor = isReached ? activeColor : inactiveColor;
    final iconColor = isCurrent || isReached ? activeColor : labelColor;
    final textStyle = isCurrent
        ? CustomFont.cairoBold(fontSize: SizeConfig.h(11), color: activeColor)
        : CustomFont.cairoMedium(fontSize: SizeConfig.h(11), color: labelColor);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: SizeConfig.w(22),
          height: SizeConfig.w(22),
          decoration: BoxDecoration(
            color: circleColor,
            shape: BoxShape.circle,
            border: Border.all(
              color: circleBorderColor,
              width: isCurrent && !isReached ? 1.6 : 1.0,
            ),
          ),
          child: _NodeContent(
            nodeText: nodeText,
            isReached: isReached,
            labelColor: labelColor,
          ),
        ),
        SizedBox(height: SizeConfig.h(8)),
        SvgPicture.asset(
          iconPath,
          width: SizeConfig.w(16),
          height: SizeConfig.w(16),
          colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
        ),
        SizedBox(height: SizeConfig.h(6)),
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: textStyle,
        ),
      ],
    );
  }
}

class _NodeContent extends StatelessWidget {
  final String? nodeText;
  final bool isReached;
  final Color labelColor;

  const _NodeContent({
    required this.nodeText,
    required this.isReached,
    required this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    final text = nodeText;
    if (text != null) {
      return Center(
        child: Text(
          text,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(11),
            color: isReached ? AppColors.onPrimaryColor : labelColor,
          ),
        ),
      );
    }

    if (!isReached) return const SizedBox.shrink();

    return Icon(
      CupertinoIcons.check_mark,
      size: SizeConfig.w(12),
      color: AppColors.onPrimaryColor,
    );
  }
}
