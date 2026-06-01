import 'package:equatable/equatable.dart';

class OrderReviewEntity extends Equatable {
  final int? id;
  final int? orderId;
  final int? userId;
  final int rate;
  final String? comment;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const OrderReviewEntity({
    required this.id,
    required this.orderId,
    required this.userId,
    required this.rate,
    required this.comment,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get hasComment => comment?.trim().isNotEmpty ?? false;

  String? get normalizedComment {
    final trimmed = comment?.trim() ?? '';
    return trimmed.isEmpty ? null : trimmed;
  }

  OrderReviewEntity copyWith({
    int? id,
    int? orderId,
    int? userId,
    int? rate,
    String? comment,
    bool clearComment = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderReviewEntity(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      userId: userId ?? this.userId,
      rate: rate ?? this.rate,
      comment: clearComment ? null : comment ?? this.comment,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    orderId,
    userId,
    rate,
    comment,
    createdAt,
    updatedAt,
  ];
}
