import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/widgets/app_field_styles.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class CustomPhoneField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String? title;
  final TextStyle? titleStyle;
  final FontWeight? titleFontWeight;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;
  final bool isRequired;

  const CustomPhoneField({
    super.key,
    required this.controller,
    required this.labelText,
    this.title,
    this.titleStyle,
    this.titleFontWeight,
    this.onChanged,
    this.validator,
    this.isRequired = true,
  });

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    Widget phoneField = Directionality(
      textDirection: TextDirection.ltr,
      child: IntlPhoneField(
        flagsButtonPadding: EdgeInsets.symmetric(horizontal: SizeConfig.h(18)),
        controller: controller,
        style: AppFieldStyles.inputText(fontSize: SizeConfig.h(16)),
        initialCountryCode: 'SA',
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        pickerDialogStyle: PickerDialogStyle(
          backgroundColor: Colors.white,
          countryNameStyle: AppFieldStyles.inputText(fontSize: 14),
          countryCodeStyle: AppFieldStyles.inputText(
            fontSize: 14,
            color: AppColors.primaryColor,
          ),
          searchFieldCursorColor: AppColors.secondaryColor,
          searchFieldInputDecoration: AppFieldStyles.decoration(
            hintText: isArabic ? 'بحث...' : 'Search...',
            hintStyle: AppFieldStyles.hintText(fontSize: 14),
            prefixIcon: const Icon(Icons.search),
            contentPadding: EdgeInsets.all(SizeConfig.h(16)),
          ),
        ),
        dropdownIconPosition: IconPosition.trailing,
        dropdownTextStyle: AppFieldStyles.inputText(fontSize: SizeConfig.h(16)),
        decoration: AppFieldStyles.decoration(
          hintText: labelText,
          hintStyle: AppFieldStyles.hintText(fontSize: SizeConfig.h(14)),
          counterText: '',
          contentPadding: EdgeInsets.all(SizeConfig.h(16)),
        ),
        onChanged: (phone) {
          onChanged?.call(phone.completeNumber);
        },
        validator: (phone) {
          if (phone == null || phone.number.isEmpty) {
            if (!isRequired) return null;
            return isArabic ? 'رقم الهاتف مطلوب' : 'Phone number is required';
          }

          bool isValid = false;
          try {
            isValid = phone.isValidNumber();
          } catch (e) {
            isValid = false;
          }

          if (!isValid) {
            return AppLocalizations.of(context)!.validation_phone_invalid;
          }

          if (validator != null) {
            return validator!(phone.completeNumber);
          }

          return null;
        },
      ),
    );

    if (title == null || title!.isEmpty) return phoneField;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title!,
          style:
              titleStyle?.copyWith(fontWeight: titleFontWeight) ??
              AppFieldStyles.title().copyWith(
                fontWeight: titleFontWeight ?? FontWeight.w700,
              ),
        ),
        SizedBox(height: SizeConfig.h(8)),
        phoneField,
      ],
    );
  }
}
