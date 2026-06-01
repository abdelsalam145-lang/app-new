import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class SupportErrorView extends StatelessWidget {
  final String? message;
  final VoidCallback onRetry;

  const SupportErrorView({super.key, this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.all(SizeConfig.w(24)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(24)),
        border: Border.all(color: AppColors.cardBorderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: SizeConfig.w(56),
            height: SizeConfig.w(56),
            decoration: BoxDecoration(
              color: AppColors.errorColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.error_outline_rounded,
              color: AppColors.errorColor,
              size: SizeConfig.w(28),
            ),
          ),
          SizedBox(height: SizeConfig.h(16)),
          Text(
            message ?? loc.error_settings_content_load_message,
            textAlign: TextAlign.center,
            style: CustomFont.cairoMedium(
              fontSize: SizeConfig.h(14),
              color: AppColors.onSurfaceColor,
            ),
          ),
          SizedBox(height: SizeConfig.h(16)),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
            label: Text(
              loc.error_retry,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(14),
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.w(18),
                vertical: SizeConfig.h(12),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(SizeConfig.w(16)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
