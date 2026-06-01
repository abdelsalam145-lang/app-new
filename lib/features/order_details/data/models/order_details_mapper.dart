import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:asemaa_elkoon/features/order_details/data/models/order_category_model.dart';
import 'package:asemaa_elkoon/features/order_details/data/models/order_details_model.dart';
import 'package:asemaa_elkoon/features/order_details/data/models/order_details_value_parser.dart';
import 'package:asemaa_elkoon/features/order_details/data/models/order_elevator_model.dart';
import 'package:asemaa_elkoon/features/order_details/data/models/order_media_list_parser.dart';
import 'package:asemaa_elkoon/features/order_details/data/models/order_person_model.dart';
import 'package:asemaa_elkoon/features/order_details/data/models/order_review_model.dart';
import 'package:asemaa_elkoon/features/order_details/data/models/order_user_model.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_status_parser.dart';

final class OrderDetailsMapper {
  const OrderDetailsMapper._();

  static OrderDetailsModel fromJson(Map<String, dynamic> json) {
    final payload = _extractPayload(json);
    final rawStatus = OrderDetailsValueParser.asString(payload['status']);
    final parsedStatus = orderDetailsStatusFromApiValue(rawStatus);
    debugPrint(
      '[OrderDetailsModel] id=${payload['id']} '
      'raw_status=$rawStatus '
      'parsed_status=$parsedStatus '
      'reason_rejected=${payload['reason_rejected']}',
    );

    final elevatorJson = _buildElevatorPayload(payload);
    debugPrint(
      '[OrderDetailsMapper] elevator_json elevator_name=${elevatorJson['elevator_name']} id=${elevatorJson['id']}',
    );
    final orderDistrict = OrderDetailsValueParser.nullableText(
      payload['district'],
    );
    final elevatorModel = OrderElevatorModel.fromJson(elevatorJson);
    debugPrint(
      '[OrderDetailsMapper] parsed elevator name="${elevatorModel.name}" district="${elevatorModel.district}"',
    );
    final parsedElevator = elevatorModel.copyWith(
      district: elevatorModel.district ?? orderDistrict,
    );

    return OrderDetailsModel(
      id: OrderDetailsValueParser.asInt(payload['id']) ?? 0,
      userId: OrderDetailsValueParser.asInt(payload['user_id']),
      managerId: OrderDetailsValueParser.asInt(payload['manager_id']),
      technicianId: OrderDetailsValueParser.asInt(payload['technician_id']),
      categoryId: OrderDetailsValueParser.asInt(payload['category_id']),
      elevatorUserId: OrderDetailsValueParser.asInt(
        payload['elevator_user_id'],
      ),
      desc: OrderDetailsValueParser.nullableText(payload['desc']) ?? '',
      status: parsedStatus,
      beforeMedia: OrderMediaListParser.parse(
        payload['before'],
        fallbackValue: payload['image_before'] ?? payload['before_image'],
      ),
      afterMedia: OrderMediaListParser.parse(
        payload['after'],
        fallbackValue: payload['image_after'] ?? payload['after_image'],
      ),
      reasonNotComplete: OrderDetailsValueParser.nullableText(
        payload['reason_not_complete'],
      ),
      reasonRejected: OrderDetailsValueParser.nullableText(
        payload['reason_rejected'],
      ),
      reasonCancelled: OrderDetailsValueParser.nullableText(
        payload['reason_cancelled'],
      ),
      spareParts: OrderDetailsValueParser.nullableText(payload['spare_parts']),
      showCancelOrder:
          OrderDetailsValueParser.asBool(payload['show_cancel_order']) ?? false,
      note: OrderDetailsValueParser.nullableText(payload['note']) ?? '',
      report: OrderDetailsValueParser.nullableText(payload['report']),
      selectedElevatorNumber: payload['elevator_number'] is String
          ? OrderDetailsValueParser.nullableText(payload['elevator_number'])
          : null,
      category: OrderCategoryModel.fromJson(
        OrderDetailsValueParser.asMap(payload['category']),
      ),
      user: OrderUserModel.fromJson(
        OrderDetailsValueParser.asMap(payload['user']),
      ),
      manager: OrderPersonModel.fromJson(
        OrderDetailsValueParser.asMap(payload['manager']),
      ),
      technician: OrderPersonModel.fromJson(
        OrderDetailsValueParser.asMap(payload['technician']),
      ),
      elevator: parsedElevator,
      review: OrderReviewModel.fromPayload(
        payload,
        fallbackOrderId: OrderDetailsValueParser.asInt(payload['id']),
        fallbackUserId: OrderDetailsValueParser.asInt(payload['user_id']),
      ),
      createdAt: OrderDetailsValueParser.parseDate(payload['created_at']),
      updatedAt: OrderDetailsValueParser.parseDate(payload['updated_at']),
    );
  }

  static Map<String, dynamic> _extractPayload(Map<String, dynamic> json) {
    final data = json['data'];
    final directData = OrderDetailsValueParser.asMap(data);
    if (directData.isNotEmpty) return directData;

    if (data is String) {
      final decoded = _tryDecodeMap(data);
      if (decoded.isNotEmpty) return decoded;
    }

    return json;
  }

  static Map<String, dynamic> _buildElevatorPayload(
    Map<String, dynamic> payload,
  ) {
    final merged = <String, dynamic>{};
    final nestedElevator = OrderDetailsValueParser.asMap(payload['elevator']);
    debugPrint(
      '[OrderDetailsMapper] nested elevator keys=${nestedElevator.keys.toList()} elevator_name=${nestedElevator['elevator_name']}',
    );
    if (nestedElevator.isNotEmpty) {
      merged.addAll(nestedElevator);
    }

    void fillFromOrder(String targetKey, List<String> sourceKeys) {
      if (OrderDetailsValueParser.hasMeaningfulValue(merged[targetKey])) return;

      for (final sourceKey in sourceKeys) {
        final value = payload[sourceKey];
        if (OrderDetailsValueParser.hasMeaningfulValue(value)) {
          merged[targetKey] = value;
          return;
        }
      }
    }

    fillFromOrder('id', ['elevator_id', 'elevator_user_id']);
    fillFromOrder('user_id', ['user_id']);
    fillFromOrder('elevator_number', ['elevator_number', 'elevator_numbers']);
    fillFromOrder('elevator_name', ['elevator_name']);
    fillFromOrder('district', ['district']);
    fillFromOrder('elevator_type', ['elevator_type']);
    fillFromOrder('location', ['location']);
    fillFromOrder('official_number', ['official_number']);
    fillFromOrder('official_name', ['official_name']);
    fillFromOrder('address', ['address']);
    fillFromOrder('is_subscribed', ['is_subscribed']);
    fillFromOrder('payment_plan', ['payment_plan']);
    fillFromOrder('city', ['city']);
    fillFromOrder('start_date', ['start_date']);
    fillFromOrder('end_date', ['end_date']);
    fillFromOrder('is_paid', ['is_paid']);
    fillFromOrder('is_active', ['is_active']);
    fillFromOrder('has_active_elevator', ['has_active_elevator']);
    fillFromOrder('lat', ['lat', 'latitude']);
    fillFromOrder('lng', ['lng', 'long', 'longitude']);

    return merged;
  }

  static Map<String, dynamic> _tryDecodeMap(String raw) {
    try {
      final decoded = jsonDecode(raw);
      return OrderDetailsValueParser.asMap(decoded);
    } catch (_) {
      return const <String, dynamic>{};
    }
  }
}
