import 'package:asemaa_elkoon/features/shared/config/app_role.dart';

class ProfileAccessPolicy {
  final bool showElevatorsSection;
  final bool canChangePhone;
  final bool restrictToNameAndPhoto;
  final bool showAverageRate;
  final bool showDeleteAccount;

  const ProfileAccessPolicy({
    required this.showElevatorsSection,
    required this.canChangePhone,
    required this.restrictToNameAndPhoto,
    required this.showAverageRate,
    required this.showDeleteAccount,
  });

  factory ProfileAccessPolicy.forRole(AppRole role) {
    switch (role) {
      case AppRole.user:
        return const ProfileAccessPolicy(
          showElevatorsSection: true,
          canChangePhone: true,
          restrictToNameAndPhoto: false,
          showAverageRate: false,
          showDeleteAccount: true,
        );
      case AppRole.technician:
        return const ProfileAccessPolicy(
          showElevatorsSection: false,
          canChangePhone: false,
          restrictToNameAndPhoto: true,
          showAverageRate: true,
          showDeleteAccount: false,
        );
      case AppRole.manager:
        return const ProfileAccessPolicy(
          showElevatorsSection: false,
          canChangePhone: false,
          restrictToNameAndPhoto: true,
          showAverageRate: false,
          showDeleteAccount: false,
        );
    }
  }
}
