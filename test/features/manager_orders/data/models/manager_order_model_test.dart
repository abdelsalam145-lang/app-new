import 'package:asemaa_elkoon/features/manager_orders/data/models/manager_order_model.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ManagerOrderModel.fromJson', () {
    test('reads category image from nested category payload', () {
      final model = ManagerOrderModel.fromJson({
        'id': 1,
        'user_id': 2,
        'category_id': 3,
        'elevator_user_id': 4,
        'desc': 'Maintenance request',
        'status': 'complete',
        'category': {
          'name': 'صيانة',
          'image':
              'https://appchat.store/capital-app/public/assets/uploads/categories/1778504222_K8xoARLSp4.svg',
        },
      });

      expect(
        model.categoryImage,
        'https://appchat.store/capital-app/public/assets/uploads/categories/1778504222_K8xoARLSp4.svg',
      );
    });

    test('falls back to top-level category image fields', () {
      final model = ManagerOrderModel.fromJson({
        'id': 1,
        'user_id': 2,
        'category_id': 3,
        'elevator_user_id': 4,
        'desc': 'Maintenance request',
        'status': 'complete',
        'category': 'صيانة',
        'category_image': 'https://example.com/category.png',
      });

      expect(model.categoryImage, 'https://example.com/category.png');
    });

    test('parses need spare parts status and spare parts text', () {
      final model = ManagerOrderModel.fromJson({
        'id': 9,
        'user_id': 2,
        'category_id': 3,
        'elevator_user_id': 4,
        'desc': 'Needs follow-up',
        'status': 'need_spare_parts',
        'spare_parts': 'Door roller and control board',
      });

      expect(model.status, OrderStatus.needSpareParts);
      expect(model.spareParts, 'Door roller and control board');
    });
  });
}
