import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class OrderDetailsMessageSection extends StatelessWidget {
  final String title;
  final String message;
  final Color backgroundColor;
  final Color accentColor;

  const OrderDetailsMessageSection({
    super.key,
    required this.title,
    required this.message,
    required this.backgroundColor,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(SizeConfig.w(18)),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(SizeConfig.w(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: CustomFont.cairoBold(
              fontSize: SizeConfig.h(15),
              color: accentColor,
            ),
          ),
          SizedBox(height: SizeConfig.h(10)),
          Text(
            message,
            style: CustomFont.cairoMedium(
              fontSize: SizeConfig.h(14),
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
