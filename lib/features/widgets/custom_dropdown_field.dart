import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/widgets/app_field_styles.dart';
import 'package:flutter/material.dart';

class AppDropdownField<T> extends StatelessWidget {
  final String hint;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final void Function(T?)? onChanged;
  final Widget? prefix;
  final Widget? icon;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final String? title;
  final TextStyle? titleStyle;
  final String? Function(T?)? validator;

  const AppDropdownField({
    super.key,
    required this.hint,
    required this.items,
    required this.onChanged,
    this.value,
    this.prefix,
    this.icon,
    this.style,
    this.hintStyle,
    this.title,
    this.titleStyle,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final matchingItemsCount = value == null
        ? 0
        : items.where((item) => item.value == value).length;
    final effectiveValue = matchingItemsCount == 1 ? value : null;

    Widget dropdownField = DropdownButtonFormField<T>(
      isExpanded: true,
      initialValue: effectiveValue,
      items: items,
      onChanged: onChanged,
      validator: validator,
      style: style ?? AppFieldStyles.inputText(fontSize: SizeConfig.h(16)),
      icon: Icon(Icons.keyboard_arrow_down, color: AppColors.onBackgroundColor),
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.h(16)),
      dropdownColor: Colors.white,
      elevation: 3,
      borderRadius: BorderRadius.circular(16),
      decoration: AppFieldStyles.decoration(
        hintText: hint,
        hintStyle:
            hintStyle ?? AppFieldStyles.hintText(fontSize: SizeConfig.h(14)),
        prefixIcon: icon ?? prefix,
        contentPadding: EdgeInsets.all(SizeConfig.h(16)),
      ),
    );

    if (title == null || title!.isEmpty) {
      return dropdownField;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title!, style: titleStyle ?? AppFieldStyles.title()),
        SizedBox(height: SizeConfig.h(8)),
        dropdownField,
      ],
    );
  }
}
