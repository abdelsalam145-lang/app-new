import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class CancelOrderButton extends StatelessWidget {
  final VoidCallback onPressed;

  const CancelOrderButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(20),
        vertical: SizeConfig.h(16),
      ),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.errorColor,
            side: const BorderSide(color: AppColors.errorColor),
            padding: EdgeInsets.symmetric(vertical: SizeConfig.h(14)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(SizeConfig.w(12)),
            ),
            textStyle: CustomFont.cairoBold(
              fontSize: SizeConfig.h(15),
            ).copyWith(height: 1.0),
          ),
          child: Text(loc.cancel_order),
        ),
      ),
    );
  }
}
