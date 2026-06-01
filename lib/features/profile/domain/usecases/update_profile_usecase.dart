import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/profile/domain/entities/update_profile_params.dart';
import 'package:asemaa_elkoon/features/profile/domain/repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository _repository;

  UpdateProfileUseCase(this._repository);

  Future<UserEntity> call(UpdateProfileParams params) =>
      _repository.updateProfile(params);
}
