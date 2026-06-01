import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class CustomerInfoBottomSheetDragHandle extends StatelessWidget {
  const CustomerInfoBottomSheetDragHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: SizeConfig.w(40),
        height: SizeConfig.h(4),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

class CustomerInfoBottomSheetHeader extends StatelessWidget {
  final String name;
  final String badgeLabel;

  const CustomerInfoBottomSheetHeader({
    super.key,
    required this.name,
    required this.badgeLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _CustomerAvatar(name: name),
        SizedBox(height: SizeConfig.h(12)),
        Text(
          name.trim().isEmpty ? '-' : name,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(18),
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: SizeConfig.h(6)),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.w(12),
            vertical: SizeConfig.h(4),
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F0F0),
            borderRadius: BorderRadius.circular(SizeConfig.w(999)),
          ),
          child: Text(
            badgeLabel,
            style: CustomFont.cairoMedium(
              fontSize: SizeConfig.h(12),
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}

class _CustomerAvatar extends StatelessWidget {
  final String name;

  const _CustomerAvatar({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: SizeConfig.w(72),
      height: SizeConfig.w(72),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryColor,
            AppColors.primaryColor.withValues(alpha: 0.75),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        _initials(name),
        style: CustomFont.cairoBold(
          fontSize: SizeConfig.h(22),
          color: Colors.white,
        ),
      ),
    );
  }

  String _initials(String rawName) {
    final parts = rawName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}
