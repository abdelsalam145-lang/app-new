import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';

extension ManagerOrderToRequestCardMapper on ManagerOrderEntity {
  OrderEntity toRequestCardOrder() {
    return OrderEntity(
      id: id,
      category: categoryName ?? descriptionText,
      categoryImage: categoryImage,
      status: status,
      createdAt: createdAt,
    );
  }
}
