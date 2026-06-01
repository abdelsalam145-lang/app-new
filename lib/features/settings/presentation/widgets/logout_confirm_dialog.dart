import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

Future<void> showLogoutConfirmDialog({
  required BuildContext context,
  required VoidCallback onConfirm,
}) {
  final loc = AppLocalizations.of(context)!;

  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(
        loc.settings_logout,
        style: CustomFont.cairoBold(fontSize: SizeConfig.h(16)),
      ),
      content: Text(
        loc.settings_logout_confirm,
        style: CustomFont.cairoRegular(fontSize: SizeConfig.h(14)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(
            loc.cancel,
            style: CustomFont.cairoMedium(
              fontSize: SizeConfig.h(14),
              color: Colors.grey,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(ctx);
            onConfirm();
          },
          child: Text(
            loc.settings_logout,
            style: CustomFont.cairoBold(
              fontSize: SizeConfig.h(14),
              color: Colors.red,
            ),
          ),
        ),
      ],
    ),
  );
}
