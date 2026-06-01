import 'package:equatable/equatable.dart';

import 'package:asemaa_elkoon/features/order_details/domain/entities/order_media_entity.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_review_entity.dart';

enum OrderDetailsStatus {
  pending,
  assigned,
  accepted,
  arrived,
  inProgress,
  complete,
  notComplete,
  needSpareParts,
  rejected,
  cancelled,
  unknown,
}

class OrderDetailsEntity extends Equatable {
  final int id;
  final int? userId;
  final int? managerId;
  final int? technicianId;
  final int? categoryId;
  final int? elevatorUserId;
  final String desc;
  final OrderDetailsStatus status;
  final List<OrderMediaEntity> beforeMedia;
  final List<OrderMediaEntity> afterMedia;
  final String? reasonNotComplete;
  final String? reasonRejected;
  final String? reasonCancelled;
  final String? spareParts;
  final bool showCancelOrder;
  final String note;
  final String? report;
  final String? selectedElevatorNumber;
  final OrderCategoryEntity category;
  final OrderUserEntity user;
  final OrderPersonEntity manager;
  final OrderPersonEntity technician;
  final OrderElevatorEntity elevator;
  final OrderReviewEntity? review;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const OrderDetailsEntity({
    required this.id,
    required this.userId,
    required this.managerId,
    required this.technicianId,
    required this.categoryId,
    required this.elevatorUserId,
    required this.desc,
    required this.status,
    required this.beforeMedia,
    required this.afterMedia,
    required this.reasonNotComplete,
    required this.reasonRejected,
    required this.reasonCancelled,
    this.spareParts,
    required this.showCancelOrder,
    required this.note,
    this.selectedElevatorNumber,
    this.report,
    required this.category,
    required this.user,
    required this.manager,
    required this.technician,
    required this.elevator,
    required this.review,
    required this.createdAt,
    required this.updatedAt,
  });

  String get categoryName => _textOrDash(category.name);

  String get elevatorType => _textOrDash(elevator.elevatorType);

  String get technicianName => _textOrDash(technician.name);

  String get visibleTechnicianName {
    final explicitName = technician.name?.trim() ?? '';
    if (explicitName.isNotEmpty) return explicitName;
    if (technicianId != null) return '#$technicianId';
    return '-';
  }

  bool get hasTechnicianId => technicianId != null;

  bool get hasTechnicianInfo =>
      hasTechnicianId ||
      _hasText(technician.name) ||
      _hasText(technician.phone) ||
      _hasText(technician.imageUrl);

  bool get hasManagerInfo =>
      managerId != null ||
      _hasText(manager.name) ||
      _hasText(manager.phone) ||
      _hasText(manager.imageUrl);

  String get resolvedCity =>
      _textOrDash(_firstFilled([elevator.city, user.city]));

  String get resolvedAddress =>
      _textOrDash(_firstFilled([user.address, elevator.address]));

  String get noteText => _textOrDash(note);

  String get descriptionText => _textOrDash(desc);

  bool get hasNote => note.trim().isNotEmpty;

  bool get hasDescription => desc.trim().isNotEmpty;

  bool get isCancellable => showCancelOrder;

  bool get hasBeforeMedia => beforeMedia.isNotEmpty;

  bool get hasAfterMedia => afterMedia.isNotEmpty;

  bool get hasReview => review != null && review!.rate > 0;

  bool get hasSpareParts => _hasText(spareParts);

  bool get canUserSubmitReview =>
      status == OrderDetailsStatus.complete && !hasReview;

  List<String> get beforeMediaUrls =>
      beforeMedia.map((item) => item.url).toList(growable: false);

  List<String> get afterMediaUrls =>
      afterMedia.map((item) => item.url).toList(growable: false);

  static String _textOrDash(String? value) {
    final trimmed = value?.trim() ?? '';
    return trimmed.isEmpty ? '-' : trimmed;
  }

  static bool _hasText(String? value) => value?.trim().isNotEmpty ?? false;

  static String? _firstFilled(Iterable<String?> values) {
    for (final value in values) {
      final trimmed = value?.trim() ?? '';
      if (trimmed.isNotEmpty) {
        return trimmed;
      }
    }
    return null;
  }

  OrderDetailsEntity copyWith({
    int? id,
    int? userId,
    int? managerId,
    int? technicianId,
    int? categoryId,
    int? elevatorUserId,
    String? desc,
    OrderDetailsStatus? status,
    List<OrderMediaEntity>? beforeMedia,
    List<OrderMediaEntity>? afterMedia,
    String? reasonNotComplete,
    bool clearReasonNotComplete = false,
    String? reasonRejected,
    bool clearReasonRejected = false,
    String? reasonCancelled,
    bool clearReasonCancelled = false,
    String? spareParts,
    bool clearSpareParts = false,
    bool? showCancelOrder,
    String? note,
    String? report,
    bool clearReport = false,
    String? selectedElevatorNumber,
    bool clearSelectedElevatorNumber = false,
    OrderCategoryEntity? category,
    OrderUserEntity? user,
    OrderPersonEntity? manager,
    OrderPersonEntity? technician,
    OrderElevatorEntity? elevator,
    OrderReviewEntity? review,
    bool clearReview = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderDetailsEntity(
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

  @override
  List<Object?> get props => [
    id,
    userId,
    managerId,
    technicianId,
    categoryId,
    elevatorUserId,
    desc,
    status,
    beforeMedia,
    afterMedia,
    reasonNotComplete,
    reasonRejected,
    reasonCancelled,
    spareParts,
    showCancelOrder,
    note,
    report,
    selectedElevatorNumber,
    category,
    user,
    manager,
    technician,
    elevator,
    review,
    createdAt,
    updatedAt,
  ];
}

class OrderCategoryEntity extends Equatable {
  final int? id;
  final String? name;
  final String? image;

  const OrderCategoryEntity({
    required this.id,
    required this.name,
    required this.image,
  });

  @override
  List<Object?> get props => [id, name, image];
}

class OrderUserEntity extends Equatable {
  final int? id;
  final String? name;
  final String? phone;
  final String? secondaryPhone;
  final String? city;
  final String? address;

  const OrderUserEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.secondaryPhone,
    required this.city,
    required this.address,
  });

  @override
  List<Object?> get props => [id, name, phone, secondaryPhone, city, address];
}

class OrderPersonEntity extends Equatable {
  final int? id;
  final String? name;
  final String? phone;
  final String? imageUrl;

  const OrderPersonEntity({
    required this.id,
    required this.name,
    required this.phone,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, phone, imageUrl];
}

class OrderElevatorEntity extends Equatable {
  final int? id;
  final int? userId;
  final List<String> elevatorNumbers;
  final String name;
  final String? elevatorType;
  final String? district;
  final String? location;
  final String? officialNumber;
  final String? officialName;
  final String? address;
  final int? isSubscribed;
  final String? paymentPlan;
  final String? city;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool? isPaid;
  final int? isActive;
  final int? hasActiveElevator;
  final double? lat;
  final double? lng;

  const OrderElevatorEntity({
    required this.id,
    required this.userId,
    required this.elevatorNumbers,
    required this.name,
    required this.elevatorType,
    required this.district,
    required this.location,
    required this.officialNumber,
    required this.officialName,
    required this.address,
    required this.isSubscribed,
    required this.paymentPlan,
    required this.city,
    required this.startDate,
    required this.endDate,
    required this.isPaid,
    required this.isActive,
    required this.hasActiveElevator,
    required this.lat,
    required this.lng,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    elevatorNumbers,
    name,
    elevatorType,
    district,
    location,
    officialNumber,
    officialName,
    address,
    isSubscribed,
    paymentPlan,
    city,
    startDate,
    endDate,
    isPaid,
    isActive,
    hasActiveElevator,
    lat,
    lng,
  ];
}
