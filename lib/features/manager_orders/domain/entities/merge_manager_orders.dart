import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';

List<ManagerOrderEntity> mergeManagerOrders(
  Iterable<ManagerOrderEntity> orders,
) {
  final byId = <int, ManagerOrderEntity>{};

  for (final order in orders) {
    final existing = byId[order.id];
    if (existing == null) {
      byId[order.id] = order;
      continue;
    }

    byId[order.id] = ManagerOrderEntity(
      id: existing.id,
      userId: existing.userId != 0 ? existing.userId : order.userId,
      managerId: existing.managerId ?? order.managerId,
      technicianId: existing.technicianId ?? order.technicianId,
      categoryId: existing.categoryId != 0
          ? existing.categoryId
          : order.categoryId,
      categoryName: existing.categoryName ?? order.categoryName,
      elevatorUserId: existing.elevatorUserId != 0
          ? existing.elevatorUserId
          : order.elevatorUserId,
      reasonNotComplete: existing.reasonNotComplete ?? order.reasonNotComplete,
      reasonRejected: existing.reasonRejected ?? order.reasonRejected,
      reasonCancelled: existing.reasonCancelled ?? order.reasonCancelled,
      spareParts: existing.spareParts ?? order.spareParts,
      desc: existing.desc.trim().isNotEmpty ? existing.desc : order.desc,
      status: order.status,
      imageBefore: existing.imageBefore ?? order.imageBefore,
      imageAfter: existing.imageAfter ?? order.imageAfter,
      createdAt: existing.createdAt ?? order.createdAt,
      updatedAt: existing.updatedAt ?? order.updatedAt,
      note: existing.note ?? order.note,
    );
  }

  return byId.values.toList(growable: false);
}
