import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/settings/presentation/models/settings_content_type.dart';
import 'package:asemaa_elkoon/features/settings/presentation/utils/open_settings_content_screen.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class AuthLegalLinks extends StatelessWidget {
  final String leadText;
  final String termsLabel;

  const AuthLegalLinks({
    super.key,
    required this.leadText,
    required this.termsLabel,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          leadText,
          style: CustomFont.cairoRegular(
            fontSize: SizeConfig.h(13),
            color: Colors.black,
          ),
        ),
        _LegalTextButton(
          label: termsLabel,
          onPressed: () => openSettingsContentScreen(
            context,
            type: SettingsContentType.termsOfUse,
          ),
        ),
        Text(
          loc.and,
          style: CustomFont.cairoRegular(
            fontSize: SizeConfig.h(13),
            color: Colors.black,
          ),
        ),
        _LegalTextButton(
          label: loc.privacy_policy,
          onPressed: () => openSettingsContentScreen(
            context,
            type: SettingsContentType.privacyPolicy,
          ),
        ),
      ],
    );
  }
}

class _LegalTextButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _LegalTextButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(4)),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        label,
        style: CustomFont.cairoBold(
          fontSize: SizeConfig.h(13),
          color: AppColors.primaryColor,
        ).copyWith(decoration: TextDecoration.underline),
      ),
    );
  }
}
