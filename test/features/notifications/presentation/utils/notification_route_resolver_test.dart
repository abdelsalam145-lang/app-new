import 'package:asemaa_elkoon/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_route_resolver.dart';
import 'package:asemaa_elkoon/features/shared/config/app_role.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NotificationRouteResolver', () {
    test('resolves technician route when payload uses top-level id', () {
      final resolver = NotificationRouteResolver(
        authLocalDataSource: _FakeAuthLocalDataSource(role: 'technician'),
      );

      final route = resolver.resolve({'id': 123, 'type': 'assign_technician'});

      expect(route, isNotNull);
    });

    test('resolves technician route when payload uses nested data id', () {
      final resolver = NotificationRouteResolver(
        authLocalDataSource: _FakeAuthLocalDataSource(role: 'technician'),
      );

      final route = resolver.resolve({
        'data': {'id': 456, 'notification_type': 'assign_technician'},
      });

      expect(route, isNotNull);
    });

    test(
      'forces user recipient for notify_user_status even in manager session',
      () {
        final role = NotificationRouteResolver.resolveRecipientRole(const {
          'order_id': 305,
          'type': 'notify_user_status',
          'status': 'arrived',
        }, fallbackRole: AppRole.manager);

        expect(role, AppRole.user);
      },
    );

    test(
      'forces user recipient for maintenance_order even in manager session',
      () {
        final role = NotificationRouteResolver.resolveRecipientRole(const {
          'order_id': 306,
          'type': 'maintenance_order',
          'status': 'pending',
        }, fallbackRole: AppRole.manager);

        expect(role, AppRole.user);
      },
    );

    test('resolves user route for maintenance_order payload', () {
      final resolver = NotificationRouteResolver(
        authLocalDataSource: _FakeAuthLocalDataSource(role: 'user'),
      );

      final route = resolver.resolve(const {
        'order_id': 425,
        'title_ar': 'طلب الصيانة',
        'title_en': 'Maintenance Request',
        'message_ar': 'سيصل الفني لإجراء الصيانة خلال أقرب مدة ممكنة',
        'message_en':
            'The technician will arrive for maintenance as soon as possible',
        'status': 'arrived',
        'type': 'maintenance_order',
      });

      expect(route, isNotNull);
    });

    test('forces manager recipient for new_order even in user session', () {
      final role = NotificationRouteResolver.resolveRecipientRole(const {
        'order_id': 307,
        'type': 'new_order',
        'status': 'pending',
      }, fallbackRole: AppRole.user);

      expect(role, AppRole.manager);
    });

    test(
      'forces manager recipient for technician_change_status even in user session',
      () {
        final role = NotificationRouteResolver.resolveRecipientRole(const {
          'order_id': 308,
          'type': 'technician_change_status',
          'status': 'in_progress',
        }, fallbackRole: AppRole.user);

        expect(role, AppRole.manager);
      },
    );
  });
}

class _FakeAuthLocalDataSource implements AuthLocalDataSource {
  final String? role;

  _FakeAuthLocalDataSource({required this.role});

  @override
  Future<void> clearRole() async {}

  @override
  Future<void> clearToken() async {}

  @override
  String? getRole() => role;

  @override
  String? getToken() => null;

  @override
  String? getSavedFcmToken() => null;

  @override
  String? getNotificationAccountKey() => 'user-1';

  @override
  Future<void> clearNotificationAccountKey() async {}

  @override
  Future<void> saveRole(String role) async {}

  @override
  Future<void> saveFcmToken(String fcmToken) async {}

  @override
  Future<void> saveNotificationAccountKey(String accountKey) async {}

  @override
  Future<void> saveToken(String token) async {}
}
