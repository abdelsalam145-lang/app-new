import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';

class TechnicianOrderEntity {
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
  final String? spareParts;
  final String desc;
  final TechnicianOrderStatus status;
  final String? imageBefore;
  final String? imageAfter;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? note;

  const TechnicianOrderEntity({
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
    this.spareParts,
    this.imageBefore,
    this.imageAfter,
    this.createdAt,
    this.updatedAt,
    this.note,
  });

  TechnicianOrderEntity copyWith({TechnicianOrderStatus? status}) {
    return TechnicianOrderEntity(
      id: id,
      userId: userId,
      managerId: managerId,
      technicianId: technicianId,
      categoryId: categoryId,
      categoryName: categoryName,
      categoryImage: categoryImage,
      elevatorUserId: elevatorUserId,
      reasonNotComplete: reasonNotComplete,
      reasonRejected: reasonRejected,
      spareParts: spareParts,
      desc: desc,
      status: status ?? this.status,
      imageBefore: imageBefore,
      imageAfter: imageAfter,
      createdAt: createdAt,
      updatedAt: updatedAt,
      note: note,
    );
  }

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
