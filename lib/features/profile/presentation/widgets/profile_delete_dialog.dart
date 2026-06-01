import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

Future<void> showProfileDeleteDialog({
  required BuildContext context,
  required VoidCallback onConfirm,
}) {
  final loc = AppLocalizations.of(context)!;

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(SizeConfig.w(16)),
      ),
      title: Text(
        loc.delete_account,
        style: CustomFont.cairoBold(
          fontSize: SizeConfig.h(18),
          color: AppColors.dangerColor,
        ),
      ),
      content: Text(
        loc.delete_account_confirmation,
        style: CustomFont.cairoRegular(fontSize: SizeConfig.h(14)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(
            loc.cancel,
            style: CustomFont.cairoMedium(color: AppColors.mutedTextColor),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.dangerColor,
          ),
          onPressed: () {
            Navigator.pop(dialogContext);
            onConfirm();
          },
          child: Text(
            loc.delete,
            style: CustomFont.cairoMedium(color: AppColors.onErrorColor),
          ),
        ),
      ],
    ),
  );
}
