import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final VoidCallback? onBackPressed;
  final Widget? trailing;
  final Color backgroundColor;

  const CustomAppBar({
    super.key,
    this.title,
    this.onBackPressed,
    this.trailing,
    this.backgroundColor = Colors.white,
  });

  @override
  Size get preferredSize => Size.fromHeight(SizeConfig.h(kToolbarHeight + 24));

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;

    return Material(
      color: backgroundColor,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.w(16),
            vertical: SizeConfig.h(12),
          ),
          child: Row(
            textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
            children: [
              _buildBackButton(context, isRTL),
              SizedBox(width: SizeConfig.w(8)),
              Expanded(child: Center(child: title ?? const SizedBox())),
              SizedBox(
                width: _iconSize(context),
                height: _iconSize(context),
                child: trailing,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context, bool isRTL) {
    final iconSize = _iconSize(context);

    return SizedBox(
      width: iconSize,
      height: iconSize,
      child: IconButton(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        onPressed: onBackPressed ?? () => Navigator.pop(context),
        icon: Icon(
          CupertinoIcons.back,
          textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }

  double _iconSize(BuildContext context) {
    final scaledSize = MediaQuery.textScalerOf(context).scale(SizeConfig.w(24));
    return scaledSize.clamp(SizeConfig.w(20), SizeConfig.w(28));
  }
}
