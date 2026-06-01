import 'package:asemaa_elkoon/features/home/domain/entities/user_profile_entity.dart';

class UserProfileModel extends UserProfileEntity {
  const UserProfileModel({required super.name, super.avatarUrl});

  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      UserProfileModel(
        name: json['name'] as String? ?? '',
        avatarUrl: json['avatar_url'] as String?,
      );
}
