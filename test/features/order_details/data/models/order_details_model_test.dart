import 'dart:convert';

import 'package:asemaa_elkoon/features/order_details/data/models/order_details_model.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('OrderDetailsModel.fromJson', () {
    test('decodes stringified nested data payloads', () {
      final payload = {
        'data': jsonEncode({
          'id': 55,
          'status': 'accepted',
          'desc': 'Technician accepted the order',
          'category': {'id': 3, 'name': 'Maintenance'},
          'user': {'id': 7, 'name': 'Customer'},
          'manager': {'id': 8, 'name': 'Manager'},
          'technician': {'id': 9, 'name': 'Tech'},
          'elevator': {
            'id': 10,
            'elevator_name': 'Main elevator',
            'elevator_number': 'A-1',
          },
        }),
      };

      final model = OrderDetailsModel.fromJson(payload);

      expect(model.id, 55);
      expect(model.status, OrderDetailsStatus.accepted);
      expect(model.desc, 'Technician accepted the order');
      expect(model.category.id, 3);
      expect(model.user.id, 7);
      expect(model.technician.id, 9);
      expect(model.elevator.id, 10);
      expect(model.elevator.elevatorNumbers, ['A-1']);
    });

    test('parses need spare parts status and spare parts message', () {
      final model = OrderDetailsModel.fromJson({
        'id': 56,
        'status': 'need_spare_parts',
        'desc': 'Waiting for parts',
        'spare_parts': 'Main rope and brake coil',
        'category': {'id': 3, 'name': 'Maintenance'},
        'user': {'id': 7, 'name': 'Customer'},
        'manager': {'id': 8, 'name': 'Manager'},
        'technician': {'id': 9, 'name': 'Tech'},
        'elevator': {'id': 10, 'elevator_name': 'Main elevator'},
      });

      expect(model.status, OrderDetailsStatus.needSpareParts);
      expect(model.spareParts, 'Main rope and brake coil');
    });
  });
}
