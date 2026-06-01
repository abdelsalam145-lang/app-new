import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/settings/domain/entities/support_info.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/support/support_phone_card.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class SupportBody extends StatelessWidget {
  final SupportInfo info;

  const SupportBody({super.key, required this.info});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      padding: EdgeInsets.all(SizeConfig.w(20)),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.headset_mic_rounded,
                color: AppColors.primaryColor,
                size: SizeConfig.w(22),
              ),
              SizedBox(width: SizeConfig.w(10)),
              Expanded(
                child: Text(
                  loc.settings_support,
                  style: CustomFont.cairoSemiBold(
                    fontSize: SizeConfig.h(16),
                    color: AppColors.onSurfaceColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.h(14)),
          Divider(color: AppColors.cardBorderColor, height: 1, thickness: 1),
          if (info.message.trim().isNotEmpty) ...[
            SizedBox(height: SizeConfig.h(16)),
            _SupportInfoSection(text: info.message.trim()),
          ],
          if (info.numbers.isNotEmpty) ...[
            SizedBox(height: SizeConfig.h(16)),
            Text(
              loc.support_contact_numbers,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(15),
                color: AppColors.onSurfaceColor,
              ),
            ),
            SizedBox(height: SizeConfig.h(12)),
            ...info.numbers.map(
              (number) => Padding(
                padding: EdgeInsets.only(bottom: SizeConfig.h(12)),
                child: SupportPhoneCard(number: number),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SupportInfoSection extends StatelessWidget {
  final String text;

  const _SupportInfoSection({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(SizeConfig.w(16)),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(SizeConfig.w(18)),
      ),
      child: Text(
        text,
        style: CustomFont.cairoRegular(
          fontSize: SizeConfig.h(14),
          color: AppColors.onSurfaceColor,
        ).copyWith(height: 1.7),
      ),
    );
  }
}
