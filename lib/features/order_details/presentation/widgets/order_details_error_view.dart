import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/constants/theme/app_button_styles.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OrderDetailsErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final bool showRetry;

  const OrderDetailsErrorView({
    super.key,
    required this.message,
    required this.onRetry,
    this.showRetry = true,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(28)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: SizeConfig.w(72),
              height: SizeConfig.w(72),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(SizeConfig.w(24)),
              ),
              child: Icon(
                CupertinoIcons.exclamationmark_triangle,
                color: AppColors.primaryColor,
                size: SizeConfig.w(30),
              ),
            ),
            SizedBox(height: SizeConfig.h(16)),
            Text(
              loc.order_details_load_error_title,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(18),
                color: Colors.black87,
              ),
            ),
            SizedBox(height: SizeConfig.h(10)),
            Text(
              message.trim().isEmpty
                  ? loc.order_details_fallback_error
                  : message,
              textAlign: TextAlign.center,
              style: CustomFont.cairoMedium(
                fontSize: SizeConfig.h(14),
                color: CupertinoColors.systemGrey.resolveFrom(context),
              ),
            ),
            if (showRetry) ...[
              SizedBox(height: SizeConfig.h(18)),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.w(24),
                    vertical: SizeConfig.h(14),
                  ),
                  shape: AppButtonStyles.roundedShape(),
                ),
                child: Text(
                  loc.error_retry,
                  style: CustomFont.cairoBold(
                    fontSize: SizeConfig.h(14),
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
