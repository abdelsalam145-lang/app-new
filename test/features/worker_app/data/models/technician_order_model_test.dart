import 'package:asemaa_elkoon/features/worker_app/data/models/technician_order_model.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TechnicianOrderModel.fromJson', () {
    test('reads category image from nested category payload', () {
      final model = TechnicianOrderModel.fromJson({
        'id': 1,
        'user_id': 2,
        'category_id': 3,
        'elevator_user_id': 4,
        'desc': 'Maintenance request',
        'status': 'complete',
        'category': {
          'id': 3,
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
      final model = TechnicianOrderModel.fromJson({
        'id': 1,
        'user_id': 2,
        'category_id': 3,
        'elevator_user_id': 4,
        'desc': 'Maintenance request',
        'status': 'complete',
        'category': 'صيانة',
        'image_url': 'https://example.com/category.webp',
      });

      expect(model.categoryImage, 'https://example.com/category.webp');
    });

    test('parses need spare parts status and spare parts text', () {
      final model = TechnicianOrderModel.fromJson({
        'id': 9,
        'user_id': 2,
        'category_id': 3,
        'elevator_user_id': 4,
        'desc': 'Needs follow-up',
        'status': 'need_spare_parts',
        'spare_parts': 'Door roller and control board',
      });

      expect(model.status, TechnicianOrderStatus.needSpareParts);
      expect(model.spareParts, 'Door roller and control board');
    });
  });
}
