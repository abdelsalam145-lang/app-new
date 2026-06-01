import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/profile/domain/entities/update_profile_params.dart';

abstract class ProfileRepository {
  Future<UserEntity> getProfile();
  Future<UserEntity> updateProfile(UpdateProfileParams params);
  Future<void> deleteProfile();
  Future<void> changePhone(String changedPhone);
  Future<void> confirmChangePhone(String changedPhone, String code);
}
