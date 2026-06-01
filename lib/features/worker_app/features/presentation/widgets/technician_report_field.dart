import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class TechnicianReportField extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  final bool isRequired;
  final bool showLabel;

  const TechnicianReportField({
    super.key,
    required this.value,
    required this.onChanged,
    this.isRequired = false,
    this.showLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final field = TextFormField(
      initialValue: value,
      onChanged: onChanged,
      minLines: 6,
      maxLines: 8,
      style: CustomFont.cairoRegular(
        fontSize: SizeConfig.h(14),
        color: AppColors.onSurfaceColor,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: loc.technician_technical_report_hint,
        hintStyle: CustomFont.cairoRegular(
          fontSize: SizeConfig.h(13),
          color: AppColors.mutedTextColor,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeConfig.w(18)),
          borderSide: const BorderSide(color: AppColors.cardBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeConfig.w(18)),
          borderSide: const BorderSide(color: AppColors.cardBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SizeConfig.w(18)),
          borderSide: const BorderSide(
            color: AppColors.primaryColor,
            width: 1.2,
          ),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: SizeConfig.w(16),
          vertical: SizeConfig.h(16),
        ),
      ),
    );

    if (!showLabel) return field;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isRequired
              ? '${loc.technician_technical_report} *'
              : loc.technician_technical_report,
          textAlign: TextAlign.start,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(15),
            color: AppColors.onSurfaceColor,
          ),
        ),
        SizedBox(height: SizeConfig.h(8)),
        field,
      ],
    );
  }
}
