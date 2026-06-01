import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/dismiss_keyboard_on_tap.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

/// Shows a cancel-order confirmation dialog with an optional reason field.
/// Returns the trimmed reason string when confirmed, or null when dismissed.
Future<String?> showCancelOrderDialog(
  BuildContext context,
  AppLocalizations loc,
) async {
  final reasonController = TextEditingController();
  try {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => DismissKeyboardOnTap(
        child: AlertDialog(
          title: Text(
            loc.cancel_order,
            style: CustomFont.cairoBold(fontSize: SizeConfig.h(16)),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  loc.cancel_order_confirm,
                  style: CustomFont.cairoRegular(fontSize: SizeConfig.h(14)),
                ),
                SizedBox(height: SizeConfig.h(14)),
                TextField(
                  controller: reasonController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: loc.cancel_reason_hint,
                    hintStyle: CustomFont.cairoRegular(
                      fontSize: SizeConfig.h(13),
                      color: AppColors.mutedTextColor,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(SizeConfig.w(10)),
                      borderSide: const BorderSide(
                        color: AppColors.cardBorderColor,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(SizeConfig.w(10)),
                      borderSide: const BorderSide(
                        color: AppColors.cardBorderColor,
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.w(12),
                      vertical: SizeConfig.h(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                loc.skip,
                style: CustomFont.cairoMedium(fontSize: SizeConfig.h(14)),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                loc.cancel_order,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(14),
                  color: AppColors.errorColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (confirmed != true) return null;
    return reasonController.text.trim();
  } finally {
    reasonController.dispose();
  }
}
