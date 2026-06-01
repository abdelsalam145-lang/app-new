import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_order_actions.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class TechnicianActionButton extends StatelessWidget {
  final TechnicianOrderAction action;
  final VoidCallback onPressed;

  const TechnicianActionButton({
    super.key,
    required this.action,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final label = action.label(loc);
    final textStyle = CustomFont.cairoBold(
      fontSize: SizeConfig.h(16),
      color: action.isPrimary ? Colors.white : AppColors.primaryColor,
    ).copyWith(height: 1.0);

    final buttonChild = Text(
      label,
      textAlign: TextAlign.center,
      style: textStyle,
    );

    if (action.isPrimary) {
      return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          elevation: 0,
          minimumSize: Size.fromHeight(SizeConfig.h(52)),
          shape: AppButtonStyles.roundedShape(),
        ),
        child: buttonChild,
      );
    }

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryColor,
        side: const BorderSide(color: AppColors.primaryColor),
        minimumSize: Size.fromHeight(SizeConfig.h(52)),
        shape: AppButtonStyles.roundedShape(),
      ),
      child: buttonChild,
    );
  }
}
