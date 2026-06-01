import 'package:asemaa_elkoon/features/auth/data/models/user_model.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/auth_session_entity.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';

/// Maps the verify-OTP API response.
///
/// API shape:
/// ```json
/// { "status": "success", "data": { "data": { "token": "...", "user": {...} } } }
/// ```
/// The authenticated account role may appear in different places depending on
/// the backend response shape. Prefer explicit session-level role fields over
/// nested user metadata, because nested user payloads can describe a related
/// customer record rather than the authenticated actor.
///
/// Backend role/type values are mapped to app roles:
/// `user` -> user, `technician`/`worker` -> technician,
/// `manager`/`admin` -> manager.
class AuthSessionModel extends AuthSessionEntity {
  const AuthSessionModel({
    required super.token,
    required super.user,
    required super.role,
    super.permissions,
    super.staffId,
    super.organizationId,
  });

  factory AuthSessionModel.fromJson(
    Map<String, dynamic> json, {
    AppRole fallbackRole = AppRole.user,
  }) {
    final inner =
        (json['data'] as Map<String, dynamic>)['data'] as Map<String, dynamic>;

    final userJson = inner['user'] as Map<String, dynamic>;
    final role = _roleFromType(
      _firstNonEmpty([
        inner['role'],
        inner['type'],
        (json['data'] as Map<String, dynamic>)['role'],
        json['role'],
        userJson['role'],
        userJson['type'],
      ]),
      fallbackRole,
    );

    final rawPermissions = inner['permissions'] as List<dynamic>?;
    final permissions =
        rawPermissions?.map((e) => e.toString()).toList() ?? const <String>[];

    return AuthSessionModel(
      token: inner['token'] as String,
      user: UserModel.fromJson(userJson),
      role: role,
      permissions: permissions,
      staffId: inner['staff_id'] as String?,
      organizationId: inner['organization_id'] as String?,
    );
  }

  static AppRole _roleFromType(String? type, AppRole fallbackRole) {
    return parseAppRole(type, fallback: fallbackRole);
  }

  static String? _firstNonEmpty(List<Object?> values) {
    for (final value in values) {
      final text = value?.toString().trim() ?? '';
      if (text.isNotEmpty) return text;
    }
    return null;
  }
}
