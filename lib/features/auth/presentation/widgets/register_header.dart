import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      children: [
        SizedBox(height: SizeConfig.h(16)),

        RepaintBoundary(
          child: Image.asset(Images.logo, height: SizeConfig.h(90)),
        ),
        SizedBox(height: SizeConfig.h(16)),
        Text(
          loc.create_account,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(24),
            color: AppColors.primaryColor,
          ),
        ),
        SizedBox(height: SizeConfig.h(8)),
        Text(
          loc.register_subtitle,
          textAlign: TextAlign.center,
          style: CustomFont.cairoRegular(
            fontSize: SizeConfig.h(14),
            color: Colors.grey,
          ),
        ),
        SizedBox(height: SizeConfig.h(20)),
      ],
    );
  }
}
