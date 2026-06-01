import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class FormHeader extends StatelessWidget {
  final bool isEditing;

  const FormHeader({super.key, required this.isEditing});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isEditing ? loc.edit_elevator : loc.add_new_elevator,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(18),
            color: AppColors.primaryColor,
          ),
        ),
        SizedBox(height: SizeConfig.h(6)),
        Text(
          loc.elevator_section_subtitle,
          style: CustomFont.cairoRegular(
            fontSize: SizeConfig.h(13),
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
