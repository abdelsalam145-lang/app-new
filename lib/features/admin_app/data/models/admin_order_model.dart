import 'package:asemaa_elkoon/features/admin_app/domain/entities/admin_order_entity.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';

class AdminOrderModel extends AdminOrderEntity {
  const AdminOrderModel({
    required super.id,
    required super.userId,
    required super.categoryId,
    required super.elevatorUserId,
    required super.desc,
    required super.status,
    super.managerId,
    super.technicianId,
    super.reasonNotComplete,
    super.reasonRejected,
    super.spareParts,
    super.categoryImage,
    super.imageBefore,
    super.imageAfter,
    super.note,
    super.createdAt,
    super.updatedAt,
  });

  factory AdminOrderModel.fromJson(Map<String, dynamic> json) {
    return AdminOrderModel(
      id: json['id'] as int,
      userId: json['user_id'] as int? ?? 0,
      managerId: json['manager_id'] as int?,
      technicianId: json['technician_id'] as int?,
      categoryId: json['category_id'] as int? ?? 0,
      elevatorUserId: json['elevator_user_id'] as int? ?? 0,
      reasonNotComplete: json['reason_not_complete'] as String?,
      reasonRejected: json['reason_rejected'] as String?,
      spareParts: json['spare_parts'] as String?,
      desc: json['desc'] as String? ?? '',
      categoryImage: _extractCategoryImage(json),
      status: _parseStatus(json['status'] as String?),
      imageBefore: json['image_before'] as String?,
      imageAfter: json['image_after'] as String?,
      note: json['note'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'] as String)
          : null,
    );
  }

  static String? _extractCategoryImage(Map<String, dynamic> json) {
    final cat = json['category'];
    if (cat is Map<String, dynamic>) {
      return (cat['image'] ?? cat['image_url'] ?? cat['icon']) as String?;
    }
    return (json['category_image'] ?? json['category_icon']) as String?;
  }

  static OrderStatus _parseStatus(String? s) {
    switch (s) {
      case 'pending':
        return OrderStatus.pending;
      case 'assigned':
        return OrderStatus.assigned;
      case 'accepted':
        return OrderStatus.accepted;
      case 'arrived':
        return OrderStatus.arrived;
      case 'in_progress':
        return OrderStatus.inProgress;
      case 'complete':
        return OrderStatus.complete;
      case 'not_complete':
        return OrderStatus.notComplete;
      case 'need_spare_parts':
        return OrderStatus.needSpareParts;
      case 'rejected':
        return OrderStatus.rejected;
      case 'cancelled':
        return OrderStatus.cancelled;
      default:
        return OrderStatus.pending;
    }
  }
}
