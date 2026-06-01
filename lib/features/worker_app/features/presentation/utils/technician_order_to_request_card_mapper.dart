import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';

extension TechnicianOrderToRequestCardMapper on TechnicianOrderEntity {
  OrderEntity toRequestCardOrder() {
    return OrderEntity(
      id: id,
      category: categoryName ?? descriptionText,
      categoryImage: categoryImage,
      status: status.toOrderStatus(),
      createdAt: createdAt,
    );
  }
}
