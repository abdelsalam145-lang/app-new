import 'dart:async';

import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_state.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:asemaa_elkoon/features/profile/presentation/utils/profile_access_policy.dart';
import 'package:asemaa_elkoon/features/settings/presentation/screens/settings_screen.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_elevators_section.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_header.dart';
import 'package:asemaa_elkoon/features/shared/config/app_config.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatefulWidget {
  final UserEntity? user;

  const ProfileScreen({super.key, this.user});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  StreamSubscription<ProfileEffect>? _effectsSubscription;
  late final AppRole _currentRole;
  late final ProfileAccessPolicy _accessPolicy;

  @override
  void initState() {
    super.initState();
    _currentRole = _resolveCurrentRole();
    _accessPolicy = ProfileAccessPolicy.forRole(_currentRole);
    final cubit = context.read<ProfileCubit>();
    cubit.loadProfile();
    _effectsSubscription = cubit.effects.listen(_onEffect);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  @override
  void dispose() {
    _effectsSubscription?.cancel();
    super.dispose();
  }

  Future<void> _onEffect(ProfileEffect effect) async {
    if (!mounted) return;

    if (effect is ProfileOperationFailed &&
        effect.operation == ProfileOperation.load) {
      AppSnackBar.error(context, effect.message);
    }
  }

  void _navigateToSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            SettingsScreen(
              profileCubit: context.read<ProfileCubit>(),
              showDeleteAccount: _accessPolicy.showDeleteAccount,
            ),
      ),
    );
  }

  void _navigateToEdit(UserEntity user) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<ProfileCubit>(),
          child: EditProfileScreen(
            user: user,
            canChangePhone: _accessPolicy.canChangePhone,
            restrictToNameAndPhoto: _accessPolicy.restrictToNameAndPhoto,
          ),
        ),
      ),
    );
  }

  AppRole _resolveCurrentRole() {
    final roleName = di.sl<AuthLocalDataSource>().getRole();
    final fallbackRole = di.sl<AppConfig>().primaryRole;

    if (roleName == null) return fallbackRole;

    return parseAppRole(roleName, fallback: fallbackRole);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Pure white background for iOS aesthetic
      body: SafeArea(
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            final user = state.user ?? widget.user;
            final showSkeleton =
                user == null && (state.isLoading || !state.hasLoadedOnce);

            return RefreshIndicator(
              color: Theme.of(context).primaryColor,
              backgroundColor: Colors.white,
              onRefresh: () async {
                // Triggers your profile load implementation and awaits its completion
                await context.read<ProfileCubit>().loadProfile();
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(20)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: SizeConfig.h(24)),
                      ProfileHeader(
                        user: user,
                        showSkeleton: showSkeleton,
                        showAverageRate: _accessPolicy.showAverageRate,
                        onEdit: user != null
                            ? () => _navigateToEdit(user)
                            : null,
                        onSettings: _navigateToSettings,
                      ),
                      if (user != null &&
                          _accessPolicy.showElevatorsSection) ...[
                        SizedBox(height: SizeConfig.h(32)),
                        ProfileElevatorsSection(
                          user: user,
                          initialCity: user.city,
                        ),
                      ],
                      SizedBox(height: SizeConfig.h(32)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
