import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_state.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManagerOrderQueueHeader extends StatelessWidget {
  const ManagerOrderQueueHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.w(20),
        vertical: SizeConfig.h(16),
      ),
      child: Row(
        children: [
          const _NotificationBell(),
          const Spacer(),
          BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              final name = state.user?.fullName.split(' ').first ?? '';
              final city = state.user?.city.apiValue ?? '';

              return Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '${loc.home_greeting}ØŒ ',
                          style: CustomFont.cairoRegular(
                            fontSize: SizeConfig.h(16),
                            color: AppColors.primaryColor,
                          ),
                        ),
                        TextSpan(
                          text: name,
                          style: CustomFont.cairoBold(
                            fontSize: SizeConfig.h(16),
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (city.isNotEmpty)
                    Text(
                      city,
                      style: CustomFont.cairoRegular(
                        fontSize: SizeConfig.h(12),
                        color: AppColors.mutedTextColor,
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _NotificationBell extends StatelessWidget {
  const _NotificationBell();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: SizeConfig.w(40),
          height: SizeConfig.w(40),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F7FF),
            borderRadius: BorderRadius.circular(SizeConfig.w(12)),
          ),
          child: Icon(
            Icons.notifications_none_rounded,
            color: AppColors.primaryColor,
            size: SizeConfig.w(22),
          ),
        ),
        Positioned(
          top: SizeConfig.w(6),
          right: SizeConfig.w(6),
          child: Container(
            width: SizeConfig.w(8),
            height: SizeConfig.w(8),
            decoration: const BoxDecoration(
              color: AppColors.dangerColor,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}
