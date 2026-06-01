import 'package:asemaa_elkoon/core/helper/backend_date_parser.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';

class TechnicianOrderModel extends TechnicianOrderEntity {
  static const BackendDateDisplayMode _dateDisplayMode =
      BackendDateDisplayMode.convertToLocal;

  const TechnicianOrderModel({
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
    super.spareParts,
    super.imageBefore,
    super.imageAfter,
    super.createdAt,
    super.updatedAt,
    super.note,
  });

  factory TechnicianOrderModel.fromJson(Map<String, dynamic> json) {
    // Prefer the nested category object (backend-translated via Accept-Language).
    // Flat string fallbacks (category_name / service_name) are not language-aware.
    final categoryPayload = json['category'] is Map
        ? json['category']
        : json['category_name'] ?? json['service_name'] ?? json['category'];

    return TechnicianOrderModel(
      id: _asInt(json['id']) ?? 0,
      userId: _asInt(json['user_id'] ?? json['customer_id']) ?? 0,
      managerId: _asInt(json['manager_id']),
      technicianId: _asInt(json['technician_id']),
      categoryId: _parseCategoryId(json['category_id'], categoryPayload) ?? 0,
      categoryName: _parseCategoryName(categoryPayload),
      categoryImage: _parseCategoryImage(categoryPayload, json),
      elevatorUserId:
          _asInt(json['elevator_user_id'] ?? json['elevator_id']) ?? 0,
      reasonNotComplete: _nullableText(
        json['reason_not_complete'] ?? json['not_complete_reason'],
      ),
      reasonRejected: _nullableText(
        json['reason_rejected'] ?? json['rejection_reason'],
      ),
      spareParts: _nullableText(json['spare_parts']),
      desc: _nullableText(json['desc'] ?? json['description']) ?? '',
      status: _parseStatus(_nullableText(json['status'])),
      imageBefore: _nullableText(
        json['image_before'] ?? json['before_image'] ?? json['before'],
      ),
      imageAfter: _nullableText(
        json['image_after'] ?? json['after_image'] ?? json['after'],
      ),
      createdAt: _parseDate(_nullableText(json['created_at'])),
      updatedAt: _parseDate(_nullableText(json['updated_at'])),
      note: _nullableText(json['note'] ?? json['notes']),
    );
  }

  static String? _parseCategoryName(dynamic value) {
    if (value is String) return _nullableText(value);
    if (value is Map) {
      return _nullableText(value['name'] ?? value['title']);
    }
    return null;
  }

  static int? _parseCategoryId(dynamic rawId, dynamic categoryValue) {
    final directId = _asInt(rawId);
    if (directId != null) return directId;
    if (categoryValue is Map) {
      return _asInt(categoryValue['id']);
    }
    return null;
  }

  static String? _parseCategoryImage(
    dynamic categoryValue,
    Map<String, dynamic> json,
  ) {
    final categoryMap = categoryValue is Map ? categoryValue : null;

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

  static int? _asInt(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value.trim());
    return null;
  }

  static String? _nullableText(dynamic value) {
    final raw = value?.toString().trim() ?? '';
    return raw.isEmpty ? null : raw;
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

  static TechnicianOrderStatus _parseStatus(String? status) {
    switch (status) {
      case 'pending':
        return TechnicianOrderStatus.pending;
      case 'assigned':
        return TechnicianOrderStatus.assigned;
      case 'accepted':
        return TechnicianOrderStatus.accepted;
      case 'arrived':
        return TechnicianOrderStatus.arrived;
      case 'in_progress':
        return TechnicianOrderStatus.inProgress;
      case 'complete':
        return TechnicianOrderStatus.complete;
      case 'not_complete':
        return TechnicianOrderStatus.notComplete;
      case 'need_spare_parts':
        return TechnicianOrderStatus.needSpareParts;
      case 'rejected':
        return TechnicianOrderStatus.rejected;
      case 'cancelled':
        return TechnicianOrderStatus.cancelled;
      default:
        return TechnicianOrderStatus.pending;
    }
  }
}
