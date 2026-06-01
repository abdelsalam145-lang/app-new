import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/phone_formatter.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_info_tile.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_section_title.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class EditProfilePhoneSection extends StatelessWidget {
  final String phoneNumber;
  final VoidCallback onEditPhone;

  const EditProfilePhoneSection({
    super.key,
    required this.phoneNumber,
    required this.onEditPhone,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: ProfileSectionTitle(loc.phone_number)),
            TextButton.icon(
              onPressed: onEditPhone,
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
          value: PhoneFormatter.display(phoneNumber),
          showSkeleton: false,
          textDirection: TextDirection.ltr,
        ),
      ],
    );
  }
}
