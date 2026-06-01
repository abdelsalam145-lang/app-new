import 'package:asemaa_elkoon/core/helper/backend_date_parser.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';

class ManagerOrderModel extends ManagerOrderEntity {
  static const BackendDateDisplayMode _dateDisplayMode =
      BackendDateDisplayMode.convertToLocal;

  const ManagerOrderModel({
    required super.id,
    required super.userId,
    required super.categoryId,
    required super.elevatorUserId,
    required super.desc,
    required super.status,
    super.categoryName,
    super.categoryImage,
    super.managerId,
    super.technicianId,
    super.reasonNotComplete,
    super.reasonRejected,
    super.reasonCancelled,
    super.spareParts,
    super.imageBefore,
    super.imageAfter,
    super.createdAt,
    super.updatedAt,
    super.note,
  });

  factory ManagerOrderModel.fromJson(Map<String, dynamic> json) {
    return ManagerOrderModel(
      id: _asInt(json['id']) ?? 0,
      userId: _asInt(json['user_id']) ?? 0,
      managerId: _asInt(json['manager_id']),
      technicianId: _asInt(json['technician_id']),
      categoryId: _asInt(json['category_id']) ?? 0,
      categoryName: _parseCategoryName(json['category']),
      categoryImage: _parseCategoryImage(json),
      elevatorUserId: _asInt(json['elevator_user_id']) ?? 0,
      reasonNotComplete: _nullableText(json['reason_not_complete']),
      reasonRejected: _nullableText(json['reason_rejected']),
      reasonCancelled: _nullableText(json['reason_cancelled']),
      spareParts: _nullableText(json['spare_parts']),
      desc: _nullableText(json['desc']) ?? '',
      status: _parseStatus(_nullableText(json['status'])),
      imageBefore: _nullableText(json['image_before']),
      imageAfter: _nullableText(json['image_after']),
      createdAt: _parseDate(_nullableText(json['created_at'])),
      updatedAt: _parseDate(_nullableText(json['updated_at'])),
      note: _nullableText(json['note']),
    );
  }

  static String? _parseCategoryName(dynamic v) {
    if (v is String) return v.trim().isEmpty ? null : v.trim();
    if (v is Map) return _nullableText(v['name']);
    return null;
  }

  static String? _parseCategoryImage(Map<String, dynamic> json) {
    final category = json['category'];
    final categoryMap = category is Map ? category : null;

    return _firstNonEmptyText([
      categoryMap?['image'],
      categoryMap?['image_url'],
      categoryMap?['icon'],
      json['category_image'],
      json['image'],
      json['image_url'],
      json['category_icon'],
    ]);
  }

  static int? _asInt(dynamic v) {
    if (v == null) return null;
    if (v is num) return v.toInt();
    if (v is String) return int.tryParse(v.trim());
    return null;
  }

  static String? _nullableText(dynamic v) {
    final s = v?.toString().trim() ?? '';
    return s.isEmpty ? null : s;
  }

  static String? _firstNonEmptyText(Iterable<dynamic> values) {
    for (final value in values) {
      final text = value?.toString().trim() ?? '';
      if (text.isNotEmpty) return text;
    }
    return null;
  }

  static DateTime? _parseDate(String? raw) {
    return BackendDateParser.parseUtc(raw, displayMode: _dateDisplayMode);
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
