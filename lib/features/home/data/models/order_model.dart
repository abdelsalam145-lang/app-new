import 'package:asemaa_elkoon/core/helper/backend_date_parser.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';

class OrderModel extends OrderEntity {
  static const BackendDateDisplayMode _dateDisplayMode =
      BackendDateDisplayMode.convertToLocal;

  const OrderModel({
    required super.id,
    required super.category,
    required super.status,
    super.categoryImage,
    super.createdAt,
    super.elevatorName,
    super.floorNumber,
  });

  factory OrderModel.fromJson(
    Map<String, dynamic> json, {
    String? fallbackCategoryImage,
  }) {
    final categoryRaw = json['category'];
    final String category;
    final String? categoryImage;

    if (categoryRaw is Map<String, dynamic>) {
      category = categoryRaw['name'] as String? ?? '';
      categoryImage = _firstNonEmptyText([
        categoryRaw['image'],
        categoryRaw['image_url'],
        categoryRaw['icon'],
        json['category_image'],
        json['image'],
        json['image_url'],
        fallbackCategoryImage,
      ]);
    } else {
      category = categoryRaw as String? ?? '';
      categoryImage = _firstNonEmptyText([
        json['category_image'],
        json['image'],
        json['image_url'],
        fallbackCategoryImage,
      ]);
    }

    return OrderModel(
      id: json['id'] as int,
      category: category,
      categoryImage: categoryImage,
      status: _parseStatus(json['status'] as String? ?? ''),
      createdAt: _parseDate(json['created_at'] as String? ?? ''),
      elevatorName: json['elevator_name'] as String?,
      floorNumber: (json['floor_number'] as num?)?.toInt(),
    );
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

  static OrderStatus _parseStatus(String raw) {
    switch (raw.toLowerCase()) {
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
