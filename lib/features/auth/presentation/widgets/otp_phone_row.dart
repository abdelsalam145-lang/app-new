import 'package:asemaa_elkoon/core/helper/phone_formatter.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class OtpPhoneRow extends StatelessWidget {
  final String phoneNumber;
  final VoidCallback onEditTapped;

  const OtpPhoneRow({
    super.key,
    required this.phoneNumber,
    required this.onEditTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          PhoneFormatter.display(phoneNumber),
          textDirection: TextDirection.ltr,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(15),
            color: Colors.black,
          ),
        ),
        SizedBox(width: SizeConfig.w(6)),
        InkWell(
          onTap: onEditTapped,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: EdgeInsets.all(SizeConfig.w(4)),
            child: Icon(
              Icons.edit_outlined,
              size: SizeConfig.h(18),
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
