import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/phone_formatter.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_info_tile.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_section_title.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class AccountInfoSection extends StatelessWidget {
  final UserEntity? user;
  final bool showSkeleton;
  final VoidCallback? onChangePhone;

  const AccountInfoSection({
    super.key,
    required this.user,
    required this.showSkeleton,
    this.onChangePhone,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileSectionTitle(loc.full_name),
        SizedBox(height: SizeConfig.h(8)),
        ProfileInfoTile(
          icon: Icons.person_outline_rounded,
          value: user?.fullName,
          showSkeleton: showSkeleton,
        ),
        SizedBox(height: SizeConfig.h(16)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ProfileSectionTitle(loc.phone_number),
            if (onChangePhone != null)
              TextButton.icon(
                onPressed: onChangePhone,
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 16,
                  color: AppColors.primaryColor,
                ),
                label: Text(
                  loc.change_phone,
                  style: CustomFont.cairoMedium(
                    fontSize: SizeConfig.h(13),
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: SizeConfig.h(8)),
        ProfileInfoTile(
          icon: Icons.phone_outlined,
          value: user != null
              ? PhoneFormatter.display(user!.phoneNumber)
              : null,
          showSkeleton: showSkeleton,
          textDirection: TextDirection.ltr,
        ),
        SizedBox(height: SizeConfig.h(16)),
        ProfileSectionTitle(loc.city),
        SizedBox(height: SizeConfig.h(8)),
        ProfileInfoTile(
          icon: Icons.location_city_outlined,
          value: user?.city.apiValue,
          showSkeleton: showSkeleton,
        ),
        SizedBox(height: SizeConfig.h(16)),
        ProfileSectionTitle(loc.address),
        SizedBox(height: SizeConfig.h(8)),
        ProfileInfoTile(
          icon: Icons.place_outlined,
          value: user?.address,
          showSkeleton: showSkeleton,
        ),
      ],
    );
  }
}
