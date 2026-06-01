import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class ElevatorNumberActionButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback? onPressed;

  const ElevatorNumberActionButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.backgroundColor,
    required this.foregroundColor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;
    final effectiveBackgroundColor = isEnabled
        ? backgroundColor
        : AppColors.secondaryColor.withValues(alpha: 0.35);
    final effectiveForegroundColor = isEnabled
        ? foregroundColor
        : AppColors.mutedTextColor;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: effectiveBackgroundColor,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox(
            width: SizeConfig.w(44),
            height: SizeConfig.w(44),
            child: Icon(
              icon,
              color: effectiveForegroundColor,
              size: SizeConfig.w(22),
            ),
          ),
        ),
      ),
    );
  }
}
