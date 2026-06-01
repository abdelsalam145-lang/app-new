import 'package:flutter/material.dart';

class SizeConfig {
  static const double _baseWidth = 375;
  static const double _baseHeight = 812;
  static double? _screenWidth;
  static double? _screenHeight;

  static void init(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    _screenWidth = mediaQuery.size.width;
    _screenHeight = mediaQuery.size.height;
  }

  static double get screenWidth => _screenWidth ?? _fallbackSize.width;
  static double get screenHeight => _screenHeight ?? _fallbackSize.height;

  static Size get _fallbackSize {
    final views = WidgetsBinding.instance.platformDispatcher.views;
    if (views.isEmpty) {
      return const Size(_baseWidth, _baseHeight);
    }

    final view = views.first;
    final devicePixelRatio = view.devicePixelRatio == 0
        ? 1.0
        : view.devicePixelRatio;
    return Size(
      view.physicalSize.width / devicePixelRatio,
      view.physicalSize.height / devicePixelRatio,
    );
  }

  static double w(double px) => screenWidth * (px / _baseWidth);
  static double h(double px) => screenHeight * (px / _baseHeight);
}
