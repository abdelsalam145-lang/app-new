import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/phone_formatter.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  final UserEntity? user;
  final bool showSkeleton;
  final bool showAverageRate;
  final VoidCallback? onEdit;
  final VoidCallback? onSettings;

  const ProfileHeader({
    super.key,
    required this.user,
    required this.showSkeleton,
    this.showAverageRate = false,
    this.onEdit,
    this.onSettings,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        SizeConfig.w(20),
        SizeConfig.h(16),
        SizeConfig.w(20),
        SizeConfig.h(20),
      ),
      decoration: BoxDecoration(
        gradient: AppColors.ternaryGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              showSkeleton
                  ? Container(
                      width: SizeConfig.w(92),
                      height: SizeConfig.w(92),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    )
                  : ProfileAvatar(
                      name: user?.fullName ?? '',
                      imageUrl: user?.imageUrl,
                    ),
              SizedBox(height: SizeConfig.h(16)),
              showSkeleton
                  ? _SkeletonLine(
                      width: SizeConfig.w(140),
                      height: SizeConfig.h(22),
                    )
                  : Text(
                      user?.fullName ?? '',
                      style: CustomFont.cairoBold(
                        fontSize: SizeConfig.h(20),
                        color: AppColors.primaryColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
              if (showAverageRate) ...[
                SizedBox(height: SizeConfig.h(10)),
                showSkeleton
                    ? _SkeletonLine(
                        width: SizeConfig.w(100),
                        height: SizeConfig.h(16),
                      )
                    : _StarRatingRow(rate: user?.averageRate),
              ],
              SizedBox(height: SizeConfig.h(14)),
              _InfoRow(
                icon: CupertinoIcons.phone,
                showSkeleton: showSkeleton,
                skeletonWidth: SizeConfig.w(110),
                child: Text(
                  user != null ? PhoneFormatter.display(user!.phoneNumber) : '',
                  textDirection: TextDirection.ltr,
                  style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(14),
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.h(6)),
              _InfoRow(
                icon: CupertinoIcons.location,
                showSkeleton: showSkeleton,
                skeletonWidth: SizeConfig.w(130),
                child: Text(
                  user != null
                      ? '${user!.city.apiValue} - ${user!.address}'
                      : '',
                  style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(13),
                    color: AppColors.primaryColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          PositionedDirectional(
            top: 0,
            end: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onSettings != null)
                  _EditProfileIconButton(
                    tooltip: loc.nav_settings,
                    icon: CupertinoIcons.settings,
                    onTap: onSettings!,
                  ),
                if (onEdit != null) ...[
                  if (onSettings != null) SizedBox(width: SizeConfig.w(8)),
                  _EditProfileIconButton(
                    tooltip: loc.edit_profile,
                    icon: CupertinoIcons.pencil,
                    onTap: onEdit!,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EditProfileIconButton extends StatelessWidget {
  final String tooltip;
  final VoidCallback onTap;
  final IconData icon;

  const _EditProfileIconButton({
    required this.tooltip,
    required this.onTap,
    this.icon = CupertinoIcons.pencil,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: EdgeInsets.all(SizeConfig.w(10)),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.78),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.primaryColor.withValues(alpha: 0.12),
            ),
          ),
          child: Icon(icon, color: AppColors.primaryColor, size: 18),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Widget child;
  final bool showSkeleton;
  final double skeletonWidth;

  const _InfoRow({
    required this.icon,
    required this.child,
    required this.showSkeleton,
    required this.skeletonWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.white70, size: 16),
        SizedBox(width: SizeConfig.w(6)),
        showSkeleton
            ? _SkeletonLine(width: skeletonWidth, height: SizeConfig.h(14))
            : Flexible(child: child),
      ],
    );
  }
}

class _SkeletonLine extends StatelessWidget {
  final double width;
  final double height;

  const _SkeletonLine({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class _StarRatingRow extends StatelessWidget {
  final double? rate;

  const _StarRatingRow({this.rate});

  @override
  Widget build(BuildContext context) {
    final value = rate ?? 0.0;
    final filled = value.floor();
    final hasHalf = (value - filled) >= 0.5;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 1; i <= 5; i++)
          Icon(
            i <= filled
                ? Icons.star_rounded
                : (i == filled + 1 && hasHalf)
                ? Icons.star_half_rounded
                : Icons.star_outline_rounded,
            color: const Color(0xFFFFC107),
            size: SizeConfig.w(18),
          ),
        SizedBox(width: SizeConfig.w(6)),
        Text(
          value.toStringAsFixed(1),
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(13),
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }
}
