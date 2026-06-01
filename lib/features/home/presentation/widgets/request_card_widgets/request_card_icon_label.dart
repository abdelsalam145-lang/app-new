import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class RequestCardIconLabel extends StatelessWidget {
  final Widget icon;
  final String label;
  final Color color;

  const RequestCardIconLabel({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        SizedBox(width: SizeConfig.w(4)),
        Text(
          label,
          style: CustomFont.cairoRegular(
            fontSize: SizeConfig.h(11),
            color: color,
          ),
        ),
      ],
    );
  }
}
