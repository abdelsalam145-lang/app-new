import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';

class AuthSessionEntity {
  final String token;
  final UserEntity user;
  final AppRole role;
  final List<String> permissions;
  final String? staffId;
  final String? organizationId;

  const AuthSessionEntity({
    required this.token,
    required this.user,
    required this.role,
    this.permissions = const [],
    this.staffId,
    this.organizationId,
  });
}
