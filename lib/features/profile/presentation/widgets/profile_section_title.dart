import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class ProfileSectionTitle extends StatelessWidget {
  final String text;

  const ProfileSectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: CustomFont.cairoMedium(
        fontSize: SizeConfig.h(13),
        color: Colors.grey.shade600,
      ),
    );
  }
}
