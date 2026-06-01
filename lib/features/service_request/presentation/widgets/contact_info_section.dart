import 'package:asemaa_elkoon/features/service_request/presentation/widgets/section_header.dart';
import 'package:asemaa_elkoon/features/widgets/custom_text_field.dart';
import 'package:asemaa_elkoon/features/widgets/input_phone_field.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constants/theme/custom_colors.dart';
import '../../../../../core/helper/size_helper.dart';
import '../../../../../core/validators/field_validator.dart';
import '../../../../../l10n/generated/app_localizations.dart';

class ContactInfoSection extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final ValueChanged<String> onPhoneChanged;

  const ContactInfoSection({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.onPhoneChanged,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: loc.contact_info,
          subtitle: loc.contact_info_subtitle,
        ),
        SizedBox(height: SizeConfig.h(16)),
        AbsorbPointer(
          child: AppTextField(
            title: loc.full_name,
            hint: loc.enter_your_name,
            controller: nameController,
            icon: const Icon(
              Icons.person_outline,
              color: AppColors.secondaryColor,
            ),
            inputFormatters: [FieldValidator.nameFormatter],
            validator: FieldValidator.fullName(
              requiredMessage: loc.validation_required,
              tooShortMessage: loc.validation_name_too_short,
              tooLongMessage: loc.validation_name_too_long,
              invalidMessage: loc.validation_name_invalid,
              twoWordsMessage: loc.validation_name_two_words,
            ),
          ),
        ),
        SizedBox(height: SizeConfig.h(16)),
        AbsorbPointer(
          child: CustomPhoneField(
            title: loc.phone_number,
            controller: phoneController,
            labelText: loc.enter_your_phone,
            onChanged: onPhoneChanged,
          ),
        ),
      ],
    );
  }
}
