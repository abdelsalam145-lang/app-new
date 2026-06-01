import 'dart:async';

import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_state.dart';
import 'package:asemaa_elkoon/features/auth/presentation/screens/login_screen.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_state.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_delete_dialog.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/settings_state.dart';
import 'package:asemaa_elkoon/features/settings/presentation/models/settings_content_type.dart';
import 'package:asemaa_elkoon/features/settings/presentation/screens/support_screen.dart';
import 'package:asemaa_elkoon/features/settings/presentation/utils/open_settings_content_screen.dart';
import 'package:asemaa_elkoon/features/payment/presentation/screens/payment_amount_screen.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/settings_tile.dart';
import 'package:asemaa_elkoon/features/settings/presentation/widgets/logout_confirm_dialog.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_cubit.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_state.dart';

class SettingsScreen extends StatelessWidget {
  final ProfileCubit? profileCubit;
  final bool showDeleteAccount;

  const SettingsScreen({
    super.key,
    this.profileCubit,
    this.showDeleteAccount = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget child = BlocProvider(
      create: (_) => sl<SettingsCubit>(),
      child: _SettingsView(
        hasProfileActions: profileCubit != null,
        showDeleteAccount: profileCubit != null && showDeleteAccount,
      ),
    );

    if (profileCubit != null) {
      child = BlocProvider.value(value: profileCubit!, child: child);
    }

    return child;
  }
}

class _SettingsView extends StatefulWidget {
  final bool hasProfileActions;
  final bool showDeleteAccount;

  const _SettingsView({
    required this.hasProfileActions,
    required this.showDeleteAccount,
  });

  @override
  State<_SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<_SettingsView> {
  StreamSubscription<ProfileEffect>? _profileEffectsSubscription;

  @override
  void initState() {
    super.initState();
    if (widget.hasProfileActions) {
      _profileEffectsSubscription = context.read<ProfileCubit>().effects.listen(
        _onProfileEffect,
      );
    }
  }

  @override
  void dispose() {
    _profileEffectsSubscription?.cancel();
    super.dispose();
  }

  Future<void> _onProfileEffect(ProfileEffect effect) async {
    if (!mounted) return;
    final loc = AppLocalizations.of(context)!;

    if (effect is ProfileOperationFailed &&
        effect.operation == ProfileOperation.delete) {
      AppSnackBar.error(context, effect.message);
      return;
    }

    if (effect is ProfileDeletedSuccessfully) {
      AppSnackBar.success(context, loc.delete_account_success);
      await context.read<AuthCubit>().logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is LoggedOut) {
          Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (_) => false,
          );
        }
      },
      child: BlocListener<SettingsCubit, SettingsState>(
        listenWhen: (prev, curr) => curr.toggleError != null,
        listener: (context, state) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.toggleError!)));
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(
            title: Text(
              loc.nav_settings,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(18),
                color: AppColors.primaryColor,
              ),
            ),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.w(20),
              vertical: SizeConfig.h(16),
            ),
            child: Column(
              children: [
                _SettingsCard(
                  loc: loc,
                  showDeleteAccount: widget.showDeleteAccount,
                ),
                SizedBox(height: SizeConfig.h(24)),
                _LogoutButton(loc: loc),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final AppLocalizations loc;
  final bool showDeleteAccount;

  const _SettingsCard({required this.loc, required this.showDeleteAccount});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(SizeConfig.w(14)),
        border: Border.all(color: AppColors.cardBorderColor),
      ),
      child: Column(
        children: [
          _NotificationsTile(loc: loc),
          _LanguageTile(loc: loc),
          _NavTile(
            icon: Icons.credit_card_rounded,
            title: 'السداد الإلكتروني',
            onTap: () =>
                Navigator.of(context).push(PaymentAmountScreen.route()),
          ),
          _NavTile(
            icon: Icons.description_outlined,
            title: loc.terms_of_use,
            onTap: () => openSettingsContentScreen(
              context,
              type: SettingsContentType.termsOfUse,
            ),
          ),
          _NavTile(
            icon: Icons.headset_mic_rounded,
            title: loc.settings_support,
            onTap: () => Navigator.of(context).push(SupportScreen.route()),
          ),
          _NavTile(
            icon: Icons.shield_outlined,
            title: loc.settings_privacy_policy,
            showDivider: showDeleteAccount,
            onTap: () => openSettingsContentScreen(
              context,
              type: SettingsContentType.privacyPolicy,
            ),
          ),
          if (showDeleteAccount) _DeleteAccountTile(loc: loc),
        ],
      ),
    );
  }
}

class _DeleteAccountTile extends StatelessWidget {
  final AppLocalizations loc;

  const _DeleteAccountTile({required this.loc});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state.user == null && !state.isDeleteLoading) {
          return const SizedBox.shrink();
        }

        return SettingsTile(
          icon: Icons.delete_outline_rounded,
          title: loc.delete_account,
          iconColor: AppColors.dangerColor,
          titleColor: AppColors.dangerColor,
          showDivider: false,
          onTap: state.isDeleteLoading
              ? null
              : () => showProfileDeleteDialog(
                  context: context,
                  onConfirm: () => context.read<ProfileCubit>().deleteProfile(),
                ),
          trailing: state.isDeleteLoading
              ? SizedBox(
                  width: SizeConfig.w(20),
                  height: SizeConfig.w(20),
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.dangerColor,
                  ),
                )
              : null,
        );
      },
    );
  }
}

class _NotificationsTile extends StatelessWidget {
  final AppLocalizations loc;
  const _NotificationsTile({required this.loc});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        return SettingsTile(
          icon: Icons.notifications_outlined,
          title: loc.settings_notifications,
          trailing: Switch(
            value: state.notificationsEnabled,
            onChanged: state.isTogglingNotifications
                ? null
                : (v) => context.read<SettingsCubit>().toggleNotifications(v),
            activeThumbColor: AppColors.primaryColor,
            activeTrackColor: AppColors.primaryColor.withValues(alpha: 0.5),
          ),
        );
      },
    );
  }
}

class _LanguageTile extends StatelessWidget {
  final AppLocalizations loc;
  const _LanguageTile({required this.loc});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, langState) {
        final isArabic = langState.locale.languageCode == 'ar';
        return SettingsTile(
          icon: Icons.language_rounded,
          title: loc.settings_language,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _LangChip(
                label: loc.settings_arabic,
                selected: isArabic,
                onTap: () => context.read<LanguageCubit>().changeLanguage('ar'),
              ),
              SizedBox(width: SizeConfig.w(8)),
              _LangChip(
                label: loc.settings_english,
                selected: !isArabic,
                onTap: () => context.read<LanguageCubit>().changeLanguage('en'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _NavTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final bool showDivider;

  const _NavTile({
    required this.icon,
    required this.title,
    this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final isRTL = Directionality.of(context) == TextDirection.rtl;
    return SettingsTile(
      icon: icon,
      title: title,
      showDivider: showDivider,
      onTap: onTap,
      trailing: onTap == null
          ? null
          : Icon(
              isRTL ? Icons.chevron_right_rounded : Icons.chevron_left_rounded,
              size: SizeConfig.w(20),
              color: AppColors.mutedTextColor,
            ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  final AppLocalizations loc;
  const _LogoutButton({required this.loc});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () => showLogoutConfirmDialog(
          context: context,
          onConfirm: () => context.read<AuthCubit>().logout(),
        ),
        icon: Icon(
          Icons.logout_rounded,
          color: AppColors.errorColor,
          size: SizeConfig.w(20),
        ),
        label: Text(
          loc.settings_logout,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(15),
            color: AppColors.errorColor,
          ),
        ),
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: SizeConfig.h(16)),
          side: BorderSide(color: AppColors.errorColor, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(SizeConfig.w(14)),
          ),
        ),
      ),
    );
  }
}

class _LangChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _LangChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.w(12),
          vertical: SizeConfig.h(6),
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(SizeConfig.w(20)),
          border: Border.all(
            color: selected ? AppColors.primaryColor : Colors.grey.shade300,
          ),
        ),
        child: Text(
          label,
          style: CustomFont.cairoMedium(
            fontSize: SizeConfig.h(12),
            color: selected ? Colors.white : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }
}
