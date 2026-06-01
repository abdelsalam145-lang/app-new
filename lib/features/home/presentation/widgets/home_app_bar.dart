import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget {
  final UserEntity? profile;
  final VoidCallback? onProfileTap;

  const HomeAppBar({super.key, this.profile, this.onProfileTap});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final localeCode = Localizations.localeOf(context).languageCode;
    final greetingSeparator = localeCode == 'ar' ? '\u060C' : ',';
    final profileName = profile == null || profile!.fullName.trim().isEmpty
        ? loc.home_profile_placeholder
        : profile!.fullName.trim();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: onProfileTap,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ProfileAvatar(
                name: profileName,
                imageUrl: profile?.imageUrl,
                size: 44,
              ),
              SizedBox(width: SizeConfig.w(12)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '${loc.home_greeting}$greetingSeparator ',
                          style: CustomFont.cairoRegular(
                            fontSize: SizeConfig.h(16),
                            color: Colors.black87,
                          ),
                        ),
                        TextSpan(
                          text: profileName,
                          style: CustomFont.cairoBold(
                            fontSize: SizeConfig.h(16),
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    loc.home_subtitle,
                    style: CustomFont.cairoRegular(
                      fontSize: SizeConfig.h(12),
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
