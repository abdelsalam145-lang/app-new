import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/phone_formatter.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/customer_info_bottom_sheet/customer_info_bottom_sheet_actions.dart';
import 'package:flutter/material.dart';

class CustomerInfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget value;
  final List<Widget> trailing;
  final VoidCallback? onTap;

  const CustomerInfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.trailing = const <Widget>[],
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: EdgeInsets.all(SizeConfig.w(14)),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(SizeConfig.w(14)),
        border: Border.all(color: AppColors.cardBorderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CustomerInfoLeadingIcon(icon: icon),
          SizedBox(width: SizeConfig.w(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(11),
                    color: AppColors.mutedTextColor,
                  ),
                ),
                SizedBox(height: SizeConfig.h(2)),
                value,
              ],
            ),
          ),
          if (trailing.isNotEmpty) ...[
            SizedBox(width: SizeConfig.w(8)),
            Row(mainAxisSize: MainAxisSize.min, children: trailing),
          ],
        ],
      ),
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(SizeConfig.w(14)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(SizeConfig.w(14)),
        child: content,
      ),
    );
  }
}

class CustomerInfoTextTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color valueColor;
  final TextDirection? textDirection;
  final int maxLines;
  final TextOverflow overflow;
  final List<Widget> trailing;
  final VoidCallback? onTap;

  const CustomerInfoTextTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor = Colors.black87,
    this.textDirection,
    this.maxLines = 10,
    this.overflow = TextOverflow.clip,
    this.trailing = const <Widget>[],
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CustomerInfoTile(
      icon: icon,
      label: label,
      onTap: onTap,
      trailing: trailing,
      value: Text(
        value,
        textDirection: textDirection,
        maxLines: maxLines,
        overflow: overflow,
        style: CustomFont.cairoBold(
          fontSize: SizeConfig.h(14),
          color: valueColor,
        ),
      ),
    );
  }
}

class CustomerInfoNumberTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final List<Widget> trailing;
  final VoidCallback? onTap;

  const CustomerInfoNumberTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.trailing = const <Widget>[],
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CustomerInfoTile(
      icon: icon,
      label: label,
      onTap: onTap,
      trailing: trailing,
      value: Text(
        value,
        textDirection: TextDirection.ltr,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: CustomFont.cairoMedium(
          fontSize: SizeConfig.h(12),
          color: AppColors.primaryColor.withValues(alpha: 0.72),
        ),
      ),
    );
  }
}

class CustomerPhoneTile extends StatelessWidget {
  final String label;
  final String value;

  const CustomerPhoneTile({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final displayValue = PhoneFormatter.display(value);

    return CustomerInfoNumberTile(
      icon: Icons.phone_rounded,
      label: label,
      value: displayValue,
      onTap: () => CustomerInfoBottomSheetActions.call(displayValue),
      trailing: [
        CustomerInfoIconActionButton(
          icon: Icons.copy_rounded,
          tooltip: 'Copy',
          onTap: () =>
              CustomerInfoBottomSheetActions.copy(context, displayValue),
        ),
        SizedBox(width: SizeConfig.w(6)),
        PhoneCallCircleButton(phone: displayValue),
      ],
    );
  }
}

class CustomerInfoIconActionButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final Color color;
  final Color background;

  const CustomerInfoIconActionButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.color = AppColors.mutedTextColor,
    this.background = const Color(0xFFF0F0F0),
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(SizeConfig.w(8)),
          child: Container(
            padding: EdgeInsets.all(SizeConfig.w(7)),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(SizeConfig.w(8)),
            ),
            child: Icon(icon, size: SizeConfig.w(16), color: color),
          ),
        ),
      ),
    );
  }
}

class PhoneCallCircleButton extends StatelessWidget {
  final String? phone;
  final double size;

  const PhoneCallCircleButton({super.key, this.phone, this.size = 40});

  bool get _canCall => phone?.trim().isNotEmpty ?? false;

  @override
  Widget build(BuildContext context) {
    final background = _canCall
        ? AppColors.statusCompleteBg
        : const Color(0xFFF2F4F7);
    final iconColor = _canCall
        ? AppColors.successColor
        : AppColors.mutedTextColor;
    final icon = _canCall ? Icons.call_outlined : Icons.person_outline_rounded;

    final button = Container(
      width: SizeConfig.w(size),
      height: SizeConfig.w(size),
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Icon(icon, color: iconColor, size: SizeConfig.w(size * 0.5)),
    );

    if (!_canCall) return button;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => CustomerInfoBottomSheetActions.call(phone!),
        borderRadius: BorderRadius.circular(SizeConfig.w(999)),
        child: button,
      ),
    );
  }
}

class _CustomerInfoLeadingIcon extends StatelessWidget {
  final IconData icon;

  const _CustomerInfoLeadingIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.w(36),
      height: SizeConfig.w(36),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(SizeConfig.w(10)),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: SizeConfig.w(18), color: AppColors.primaryColor),
    );
  }
}
