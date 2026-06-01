import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';

class ManagerOrderEntity {
  final int id;
  final int userId;
  final int? managerId;
  final int? technicianId;
  final int categoryId;
  final String? categoryName;
  final String? categoryImage;
  final int elevatorUserId;
  final String? reasonNotComplete;
  final String? reasonRejected;
  final String? reasonCancelled;
  final String? spareParts;
  final String desc;
  final OrderStatus status;
  final String? imageBefore;
  final String? imageAfter;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? note;

  const ManagerOrderEntity({
    required this.id,
    required this.userId,
    required this.categoryId,
    required this.elevatorUserId,
    required this.desc,
    required this.status,
    this.categoryName,
    this.categoryImage,
    this.managerId,
    this.technicianId,
    this.reasonNotComplete,
    this.reasonRejected,
    this.reasonCancelled,
    this.spareParts,
    this.imageBefore,
    this.imageAfter,
    this.createdAt,
    this.updatedAt,
    this.note,
  });

  bool get hasManager => managerId != null;

  bool get hasTechnician => technicianId != null;

  bool get hasNote => note?.trim().isNotEmpty ?? false;

  bool get hasBeforeImage => imageBefore?.trim().isNotEmpty ?? false;

  bool get hasAfterImage => imageAfter?.trim().isNotEmpty ?? false;

  bool get hasImages => hasBeforeImage || hasAfterImage;

  bool get hasRejectedReason => reasonRejected?.trim().isNotEmpty ?? false;

  bool get hasNotCompleteReason =>
      reasonNotComplete?.trim().isNotEmpty ?? false;

  bool get hasSpareParts => spareParts?.trim().isNotEmpty ?? false;

  String get descriptionText {
    final trimmed = desc.trim();
    return trimmed.isEmpty ? '-' : trimmed;
  }
}
