import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/widgets/app_field_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final Widget? prefix;
  final Widget? icon;
  final Widget? suffixIcon;
  final int maxLines;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final String? title;
  final TextStyle? titleStyle;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;

  const AppTextField({
    super.key,
    required this.hint,
    required this.controller,
    this.prefix,
    this.icon,
    this.suffixIcon,
    this.maxLines = 1,
    this.style,
    this.hintStyle,
    this.title,
    this.titleStyle,
    this.validator,
    this.inputFormatters,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    Widget textField = TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: style ?? AppFieldStyles.inputText(fontSize: SizeConfig.h(16)),
      validator: validator,
      inputFormatters: inputFormatters,
      keyboardType: keyboardType,
      decoration: AppFieldStyles.decoration(
        hintText: hint,
        hintStyle:
            hintStyle ?? AppFieldStyles.hintText(fontSize: SizeConfig.h(14)),
        prefixIcon: icon ?? prefix,
        suffixIcon: suffixIcon,
        contentPadding: EdgeInsets.all(SizeConfig.h(16)),
      ),
    );

    if (title == null || title!.isEmpty) {
      return textField;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title!, style: titleStyle ?? AppFieldStyles.title()),
        SizedBox(height: SizeConfig.h(8)),
        textField,
      ],
    );
  }
}
