import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const ActionButtons({super.key, this.onEdit, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onEdit,
            icon: const Icon(CupertinoIcons.pencil, size: 16),
            label: Text(loc.edit_elevator, textAlign: TextAlign.center),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primaryColor,
              side: BorderSide(
                color: AppColors.primaryColor.withValues(alpha: 0.4),
              ),
              shape: AppButtonStyles.roundedShape(),
              textStyle: CustomFont.cairoMedium(fontSize: SizeConfig.h(13)),
              padding: EdgeInsets.symmetric(vertical: SizeConfig.h(11)),
            ),
          ),
        ),
        SizedBox(width: SizeConfig.w(10)),
        Expanded(
          child: FilledButton.icon(
            onPressed: onDelete,
            icon: const Icon(CupertinoIcons.trash, size: 16),
            label: Text(loc.delete, textAlign: TextAlign.center),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.dangerColor,
              shape: AppButtonStyles.roundedShape(),
              textStyle: CustomFont.cairoMedium(fontSize: SizeConfig.h(13)),
              padding: EdgeInsets.symmetric(vertical: SizeConfig.h(11)),
            ),
          ),
        ),
      ],
    );
  }
}
