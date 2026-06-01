import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class EditAction extends StatelessWidget {
  final UserEntity? user;
  final ValueChanged<UserEntity> onTap;

  const EditAction({super.key, required this.user, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    if (user == null) return const SizedBox.shrink();

    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: TextButton.icon(
        onPressed: () => onTap(user!),
        icon: const Icon(
          Icons.edit_outlined,
          size: 18,
          color: AppColors.primaryColor,
        ),
        label: Text(
          loc.edit_profile,
          style: CustomFont.cairoMedium(
            fontSize: SizeConfig.h(14),
            color: AppColors.primaryColor,
          ),
        ),
      ),
    );
  }
}
