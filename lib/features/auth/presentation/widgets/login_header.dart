import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/widgets/language_button.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: LanguageToggleButton(),
        ),
        SizedBox(height: SizeConfig.h(8)),
        RepaintBoundary(
          child: Image.asset(Images.logo, height: SizeConfig.h(100)),
        ),
        SizedBox(height: SizeConfig.h(16)),
        Text(
          loc.welcome_back,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(24),
            color: AppColors.primaryColor,
          ),
        ),
        SizedBox(height: SizeConfig.h(8)),
        Text(
          loc.enter_the_data,
          textAlign: TextAlign.center,
          style: CustomFont.cairoRegular(
            fontSize: SizeConfig.h(14),
            color: Colors.grey,
          ),
        ),
        SizedBox(height: SizeConfig.h(24)),
      ],
    );
  }
}
