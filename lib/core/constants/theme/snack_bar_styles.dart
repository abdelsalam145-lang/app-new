import 'package:flutter/material.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/snack_bar_type.dart';

abstract final class SnackBarStyles {
  // Duration
  static const Duration displayDuration = Duration(seconds: 3);

  // Layout
  static const double borderRadius = 16;
  static const double shadowBlurRadius = 12;
  static const double shadowOpacity = 0.35;
  static const Offset shadowOffset = Offset(0, 4);
  static const double iconSize = 26;
  static const double horizontalPadding = 16;
  static const double verticalPadding = 13;
  static const double iconTextSpacing = 12;
  static const double titleMessageSpacing = 3;

  static EdgeInsets overlayPadding(BuildContext context) {
    final mediaQuery = MediaQuery.maybeOf(context);
    final safeTop = mediaQuery?.viewPadding.top ?? 0;

    return EdgeInsets.fromLTRB(16, safeTop + 16, 16, 16);
  }

  // Colors per type
  static Color backgroundColor(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return const Color(0xFF2E7D32);
      case SnackBarType.error:
        return const Color(0xFFD32F2F);
      case SnackBarType.warning:
        return const Color(0xFFF57C00);
      case SnackBarType.info:
        return const Color(0xFF1565C0);
    }
  }

  static IconData icon(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return Icons.check_circle_rounded;
      case SnackBarType.error:
        return Icons.error_rounded;
      case SnackBarType.warning:
        return Icons.warning_rounded;
      case SnackBarType.info:
        return Icons.info_rounded;
    }
  }
}
