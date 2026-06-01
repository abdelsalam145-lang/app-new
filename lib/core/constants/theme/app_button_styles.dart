import 'package:flutter/material.dart';

abstract final class AppButtonStyles {
  static const double radius = 30;

  static RoundedRectangleBorder roundedShape({
    double radius = AppButtonStyles.radius,
  }) {
    return RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
  }
}
