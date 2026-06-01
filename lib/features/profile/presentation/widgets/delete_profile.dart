import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:flutter/material.dart';

class DeleteAction extends StatelessWidget {
  final UserEntity? user;
  final bool isDeleteLoading;
  final String label;
  final Future<void> Function() onTap;

  const DeleteAction({
    super.key,
    required this.user,
    required this.isDeleteLoading,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (user == null) return const SizedBox.shrink();

    return Center(
      child: isDeleteLoading
          ? const CircularProgressIndicator(color: AppColors.dangerColor)
          : TextButton.icon(
              onPressed: onTap,
              icon: const Icon(
                Icons.delete_outline,
                color: AppColors.dangerColor,
              ),
              label: Text(
                label,
                style: CustomFont.cairoBold(
                  fontSize: SizeConfig.h(14),
                  color: AppColors.dangerColor,
                ),
              ),
            ),
    );
  }
}
