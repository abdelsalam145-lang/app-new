import 'package:asemaa_elkoon/features/order_details/data/models/order_details_value_parser.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_review_entity.dart';

class OrderReviewModel extends OrderReviewEntity {
  const OrderReviewModel({
    required super.id,
    required super.orderId,
    required super.userId,
    required super.rate,
    required super.comment,
    required super.createdAt,
    required super.updatedAt,
  });

  static OrderReviewEntity? fromPayload(
    Map<String, dynamic> payload, {
    required int? fallbackOrderId,
    required int? fallbackUserId,
  }) {
    for (final key in const [
      'review',
      'user_review',
      'customer_review',
      'rating_review',
    ]) {
      final parsed = tryParse(
        payload[key],
        fallbackOrderId: fallbackOrderId,
        fallbackUserId: fallbackUserId,
      );
      if (parsed != null) return parsed;
    }

    final reviews = payload['reviews'];
    if (reviews is Iterable) {
      for (final item in reviews) {
        final parsed = tryParse(
          item,
          fallbackOrderId: fallbackOrderId,
          fallbackUserId: fallbackUserId,
        );
        if (parsed != null) return parsed;
      }
    }

    final rootRate = OrderDetailsValueParser.asInt(
      payload['rate'] ??
          payload['rating'] ??
          payload['review_rate'] ??
          payload['review_rating'],
    );
    final rootComment = OrderDetailsValueParser.nullableText(
      payload['comment'] ??
          payload['review_comment'] ??
          payload['review_message'],
    );

    if ((rootRate ?? 0) <= 0 && rootComment == null) {
      return null;
    }

    return OrderReviewModel(
      id: OrderDetailsValueParser.asInt(payload['review_id']),
      orderId: fallbackOrderId,
      userId: fallbackUserId,
      rate: rootRate ?? 0,
      comment: rootComment,
      createdAt: OrderDetailsValueParser.parseDate(
        payload['review_created_at'] ?? payload['rate_created_at'],
      ),
      updatedAt: OrderDetailsValueParser.parseDate(
        payload['review_updated_at'] ?? payload['rate_updated_at'],
      ),
    );
  }

  static OrderReviewEntity? tryParse(
    dynamic value, {
    required int? fallbackOrderId,
    required int? fallbackUserId,
  }) {
    if (value is Iterable) {
      for (final item in value) {
        final parsed = tryParse(
          item,
          fallbackOrderId: fallbackOrderId,
          fallbackUserId: fallbackUserId,
        );
        if (parsed != null) return parsed;
      }
      return null;
    }

    if (value is Map) {
      return OrderReviewModel.fromJson(
        OrderDetailsValueParser.asMap(value),
        fallbackOrderId: fallbackOrderId,
        fallbackUserId: fallbackUserId,
      );
    }

    final comment = OrderDetailsValueParser.nullableText(value);
    if (comment == null) return null;

    return OrderReviewModel(
      id: null,
      orderId: fallbackOrderId,
      userId: fallbackUserId,
      rate: 0,
      comment: comment,
      createdAt: null,
      updatedAt: null,
    );
  }

  factory OrderReviewModel.fromJson(
    Map<String, dynamic> json, {
    int? fallbackOrderId,
    int? fallbackUserId,
  }) {
    final nestedData = json['data'];
    final source = OrderDetailsValueParser.asMap(nestedData).isNotEmpty
        ? OrderDetailsValueParser.asMap(nestedData)
        : json;

    final rate = OrderDetailsValueParser.asInt(
      source['rate'] ?? source['rating'] ?? source['stars'] ?? source['value'],
    );
    final comment = OrderDetailsValueParser.nullableText(
      source['comment'] ??
          source['review_comment'] ??
          source['message'] ??
          source['note'],
    );

    return OrderReviewModel(
      id: OrderDetailsValueParser.asInt(source['id'] ?? source['review_id']),
      orderId:
          OrderDetailsValueParser.asInt(source['order_id']) ?? fallbackOrderId,
      userId:
          OrderDetailsValueParser.asInt(source['user_id']) ?? fallbackUserId,
      rate: rate ?? 0,
      comment: comment,
      createdAt: OrderDetailsValueParser.parseDate(
        source['created_at'] ?? source['review_created_at'],
      ),
      updatedAt: OrderDetailsValueParser.parseDate(
        source['updated_at'] ?? source['review_updated_at'],
      ),
    );
  }
}
