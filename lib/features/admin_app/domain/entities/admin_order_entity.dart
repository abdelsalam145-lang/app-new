import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';

class AdminOrderEntity {
  final int id;
  final int userId;
  final int? managerId;
  final int? technicianId;
  final int categoryId;
  final int elevatorUserId;
  final String? reasonNotComplete;
  final String? reasonRejected;
  final String? spareParts;
  final String desc;
  final String? categoryImage;
  final OrderStatus status;
  final String? imageBefore;
  final String? imageAfter;
  final String? note;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const AdminOrderEntity({
    required this.id,
    required this.userId,
    required this.categoryId,
    required this.elevatorUserId,
    required this.desc,
    required this.status,
    this.managerId,
    this.technicianId,
    this.reasonNotComplete,
    this.reasonRejected,
    this.spareParts,
    this.categoryImage,
    this.imageBefore,
    this.imageAfter,
    this.note,
    this.createdAt,
    this.updatedAt,
  });
}
