import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:flutter/material.dart';

abstract final class AppFieldStyles {
  static TextStyle title({Color color = AppColors.mutedTextColor}) {
    return CustomFont.cairoBold(fontSize: 14, color: color);
  }

  static TextStyle inputText({
    double fontSize = 16,
    Color color = Colors.black,
  }) {
    return CustomFont.cairoRegular(fontSize: fontSize, color: color);
  }

  static TextStyle hintText({
    double fontSize = 14,
    Color color = AppColors.mutedTextColor,
  }) {
    return CustomFont.cairoRegular(fontSize: fontSize, color: color);
  }

  static InputDecoration decoration({
    required String hintText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    TextStyle? hintStyle,
    String? counterText,
    EdgeInsetsGeometry? contentPadding,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: hintStyle ?? AppFieldStyles.hintText(),
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white,
      counterText: counterText,
      contentPadding: contentPadding ?? const EdgeInsets.all(16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.secondaryColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.primaryColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.primaryColor),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.errorColor),
      ),
    );
  }
}
