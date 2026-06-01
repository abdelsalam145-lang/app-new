import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/helper/phone_formatter.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/support/support_action_button.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportPhoneCard extends StatelessWidget {
  final String number;

  const SupportPhoneCard({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final normalizedNumber = number.trim();
    final displayNumber = PhoneFormatter.display(normalizedNumber);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(SizeConfig.w(18)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(16),
        vertical: SizeConfig.h(14),
      ),
      child: Row(
        children: [
          Container(
            width: SizeConfig.w(40),
            height: SizeConfig.w(40),
            decoration: BoxDecoration(
              color: AppColors.statusCompleteBg,
              borderRadius: BorderRadius.circular(SizeConfig.w(10)),
            ),
            child: Icon(
              Icons.phone_rounded,
              color: AppColors.statusComplete,
              size: SizeConfig.w(20),
            ),
          ),
          SizedBox(width: SizeConfig.w(12)),
          Expanded(
            child: Text(
              displayNumber,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(15),
                color: AppColors.onSurfaceColor,
              ),
            ),
          ),
          SupportActionButton(
            icon: Icons.copy_rounded,
            color: AppColors.mutedTextColor,
            tooltip: loc.support_copy,
            onTap: () => _copyNumber(context, normalizedNumber),
          ),
          SizedBox(width: SizeConfig.w(8)),
          SupportActionButton(
            icon: Icons.call_rounded,
            color: AppColors.primaryColor,
            tooltip: loc.support_call,
            onTap: () => _call(normalizedNumber),
          ),
        ],
      ),
    );
  }

  void _copyNumber(BuildContext context, String number) {
    final loc = AppLocalizations.of(context)!;

    Clipboard.setData(ClipboardData(text: number));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          loc.support_copied,
          style: CustomFont.cairoRegular(
            fontSize: SizeConfig.h(13),
            color: Colors.white,
          ),
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _call(String number) async {
    final uri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
