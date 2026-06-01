import 'package:flutter/material.dart';

class CustomFont {
  static const String cairoPrimaryFont = 'Cairo';

  static TextStyle cairoRegular({
    double fontSize = 14,
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: cairoPrimaryFont,
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle cairoMedium({
    double fontSize = 14,
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: cairoPrimaryFont,
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle cairoBold({
    double fontSize = 14,
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: cairoPrimaryFont,
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static TextStyle cairoSemiBold({
    double fontSize = 14,
    Color color = Colors.black,
  }) {
    return TextStyle(
      fontFamily: cairoPrimaryFont,
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }
}
