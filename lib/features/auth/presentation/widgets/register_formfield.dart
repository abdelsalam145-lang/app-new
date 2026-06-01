import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/validators/field_validator.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/location_map_widget.dart';
import 'package:asemaa_elkoon/features/widgets/custom_dropdown_field.dart';
import 'package:asemaa_elkoon/features/widgets/custom_text_field.dart';
import 'package:asemaa_elkoon/features/widgets/input_phone_field.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class RegisterFormFields extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final UserCity? selectedCity;
  final ValueChanged<UserCity?> onCityChanged;
  final ValueChanged<String> onPhoneChanged;
  final void Function(double lat, double lng, String address) onLocationPicked;

  const RegisterFormFields({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.selectedCity,
    required this.onCityChanged,
    required this.onPhoneChanged,
    required this.onLocationPicked,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final h16 = SizeConfig.h(16);

    return Column(
      children: [
        AppTextField(
          title: loc.full_name,
          icon: const Icon(
            Icons.person_outline,
            color: AppColors.secondaryColor,
          ),
          hint: loc.enter_your_name,
          controller: nameController,
          style: CustomFont.cairoRegular(fontSize: h16, color: Colors.black),
          hintStyle: CustomFont.cairoRegular(
            fontSize: SizeConfig.h(14),
            color: Colors.grey,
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
        SizedBox(height: h16),
        CustomPhoneField(
          title: loc.phone_number,
          controller: phoneController,
          labelText: loc.enter_your_phone,
          onChanged: onPhoneChanged,
        ),
        SizedBox(height: h16),
        AppDropdownField<UserCity>(
          title: loc.city,
          icon: const Icon(
            Icons.location_on_outlined,
            color: AppColors.secondaryColor,
          ),
          hint: loc.select_city,
          value: selectedCity,
          items: [
            DropdownMenuItem(
              value: UserCity.makkah,
              child: Text(
                loc.mecca,
                style: CustomFont.cairoRegular(fontSize: SizeConfig.h(16)),
              ),
            ),
            DropdownMenuItem(
              value: UserCity.jeddah,
              child: Text(
                loc.jeddah,
                style: CustomFont.cairoRegular(fontSize: SizeConfig.h(16)),
              ),
            ),
          ],
          onChanged: onCityChanged,
          validator: (value) =>
              value == null ? loc.validation_city_required : null,
        ),
        SizedBox(height: h16),
        LocationMapWidget(onLocationPicked: onLocationPicked),
        SizedBox(height: SizeConfig.h(24)),
      ],
    );
  }
}
