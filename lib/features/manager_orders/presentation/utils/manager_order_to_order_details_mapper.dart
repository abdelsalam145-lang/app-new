import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_media_entity.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';

extension ManagerOrderToOrderDetailsMapper on ManagerOrderEntity {
  OrderDetailsEntity toOrderDetailsEntity(AppLocalizations loc) {
    return OrderDetailsEntity(
      id: id,
      userId: userId,
      managerId: managerId,
      technicianId: technicianId,
      categoryId: categoryId,
      elevatorUserId: elevatorUserId,
      desc: desc,
      status: _mapStatus(status),
      beforeMedia: _asMediaList(imageBefore),
      afterMedia: _asMediaList(imageAfter),
      reasonNotComplete: reasonNotComplete,
      reasonRejected: reasonRejected,
      reasonCancelled: reasonCancelled,
      spareParts: spareParts,
      showCancelOrder: false,
      note: note ?? '',
      report: null,
      category: OrderCategoryEntity(
        id: categoryId,
        name: categoryName ?? descriptionText,
        image: null,
      ),
      user: OrderUserEntity(
        id: userId,
        name: '#$userId',
        phone: null,
        secondaryPhone: null,
        city: null,
        address: null,
      ),
      manager: OrderPersonEntity(
        id: managerId,
        name: managerId != null ? '#$managerId' : null,
        phone: null,
      ),
      technician: OrderPersonEntity(
        id: technicianId,
        name: technicianId != null ? '#$technicianId' : null,
        phone: null,
      ),
      elevator: OrderElevatorEntity(
        id: elevatorUserId,
        userId: userId,
        elevatorNumbers: const [],
        name: '${loc.manager_elevator_id} #$elevatorUserId',
        elevatorType: '${loc.manager_category_id} #$categoryId',
        district: null,
        location: null,
        officialNumber: null,
        officialName: null,
        address: '-',
        isSubscribed: null,
        paymentPlan: null,
        city: null,
        startDate: null,
        endDate: null,
        isPaid: null,
        isActive: null,
        hasActiveElevator: null,
        lat: null,
        lng: null,
      ),
      review: null,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  List<OrderMediaEntity> _asMediaList(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return const [];
    return [OrderMediaEntity.fromUrl(trimmed)];
  }

  OrderDetailsStatus _mapStatus(OrderStatus value) {
    switch (value) {
      case OrderStatus.pending:
        return OrderDetailsStatus.pending;
      case OrderStatus.assigned:
        return OrderDetailsStatus.assigned;
      case OrderStatus.accepted:
        return OrderDetailsStatus.accepted;
      case OrderStatus.arrived:
        return OrderDetailsStatus.arrived;
      case OrderStatus.inProgress:
        return OrderDetailsStatus.inProgress;
      case OrderStatus.complete:
        return OrderDetailsStatus.complete;
      case OrderStatus.notComplete:
        return OrderDetailsStatus.notComplete;
      case OrderStatus.needSpareParts:
        return OrderDetailsStatus.needSpareParts;
      case OrderStatus.rejected:
        return OrderDetailsStatus.rejected;
      case OrderStatus.cancelled:
        return OrderDetailsStatus.cancelled;
    }
  }
}
