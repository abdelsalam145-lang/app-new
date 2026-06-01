import 'package:asemaa_elkoon/features/order_details/data/models/order_details_mapper.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_media_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_review_entity.dart';

class OrderDetailsModel extends OrderDetailsEntity {
  const OrderDetailsModel({
    required super.id,
    required super.userId,
    required super.managerId,
    required super.technicianId,
    required super.categoryId,
    required super.elevatorUserId,
    required super.desc,
    required super.status,
    required super.beforeMedia,
    required super.afterMedia,
    required super.reasonNotComplete,
    required super.reasonRejected,
    required super.reasonCancelled,
    super.spareParts,
    required super.showCancelOrder,
    required super.note,
    super.report,
    super.selectedElevatorNumber,
    required super.category,
    required super.user,
    required super.manager,
    required super.technician,
    required super.elevator,
    required super.review,
    required super.createdAt,
    required super.updatedAt,
  });

  @override
  OrderDetailsModel copyWith({
    int? id,
    int? userId,
    int? managerId,
    int? technicianId,
    int? categoryId,
    int? elevatorUserId,
    String? desc,
    String? reasonNotComplete,
    bool clearReasonNotComplete = false,
    String? reasonRejected,
    bool clearReasonRejected = false,
    String? reasonCancelled,
    bool clearReasonCancelled = false,
    String? spareParts,
    bool clearSpareParts = false,
    bool? showCancelOrder,
    String? report,
    bool clearReport = false,
    String? selectedElevatorNumber,
    bool clearSelectedElevatorNumber = false,
    OrderCategoryEntity? category,
    OrderUserEntity? user,
    OrderPersonEntity? manager,
    OrderPersonEntity? technician,
    OrderElevatorEntity? elevator,
    OrderDetailsStatus? status,
    List<OrderMediaEntity>? beforeMedia,
    List<OrderMediaEntity>? afterMedia,
    String? note,
    OrderReviewEntity? review,
    bool clearReview = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderDetailsModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      managerId: managerId ?? this.managerId,
      technicianId: technicianId ?? this.technicianId,
      categoryId: categoryId ?? this.categoryId,
      elevatorUserId: elevatorUserId ?? this.elevatorUserId,
      desc: desc ?? this.desc,
      status: status ?? this.status,
      beforeMedia: beforeMedia ?? this.beforeMedia,
      afterMedia: afterMedia ?? this.afterMedia,
      reasonNotComplete: clearReasonNotComplete
          ? null
          : reasonNotComplete ?? this.reasonNotComplete,
      reasonRejected: clearReasonRejected
          ? null
          : reasonRejected ?? this.reasonRejected,
      reasonCancelled: clearReasonCancelled
          ? null
          : reasonCancelled ?? this.reasonCancelled,
      spareParts: clearSpareParts ? null : spareParts ?? this.spareParts,
      showCancelOrder: showCancelOrder ?? this.showCancelOrder,
      note: note ?? this.note,
      report: clearReport ? null : report ?? this.report,
      selectedElevatorNumber: clearSelectedElevatorNumber
          ? null
          : selectedElevatorNumber ?? this.selectedElevatorNumber,
      category: category ?? this.category,
      user: user ?? this.user,
      manager: manager ?? this.manager,
      technician: technician ?? this.technician,
      elevator: elevator ?? this.elevator,
      review: clearReview ? null : review ?? this.review,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailsMapper.fromJson(json);
  }
}
