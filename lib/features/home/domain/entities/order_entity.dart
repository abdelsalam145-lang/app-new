enum OrderStatus {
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
}

class OrderEntity {
  final int id;
  final String category;
  final String? categoryImage;
  final OrderStatus status;
  final DateTime? createdAt;
  final String? elevatorName;
  final int? floorNumber;

  const OrderEntity({
    required this.id,
    required this.category,
    required this.status,
    this.categoryImage,
    this.createdAt,
    this.elevatorName,
    this.floorNumber,
  });
}
