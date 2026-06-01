import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/notifications/domain/entities/notification_entity.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_payload_reader.dart';
import 'package:flutter/material.dart';

enum _NotifIconType {
  pending,
  arrived,
  assigned,
  accepted,
  inProgress,
  complete,
  notComplete,
  needSpareParts,
  rejected,
  cancelled,
  reminder,
  general,
}

class NotificationIconChip extends StatelessWidget {
  final NotificationEntity notification;

  const NotificationIconChip({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final type = _resolve(notification);
    final size = SizeConfig.w(48);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _bgColor(type),
        borderRadius: BorderRadius.circular(SizeConfig.w(12)),
      ),
      child: Icon(_icon(type), color: _iconColor(type), size: SizeConfig.w(24)),
    );
  }

  static _NotifIconType _resolve(NotificationEntity notification) {
    final resolved = _resolveFromPayload(notification);
    if (resolved != null) return resolved;

    final title = notification.title.toLowerCase();
    if (title.contains('new') && title.contains('order')) {
      return _NotifIconType.pending;
    }
    if (title.contains('arriv') || title.contains('way')) {
      return _NotifIconType.arrived;
    }
    if (title.contains('assign')) return _NotifIconType.assigned;
    if (title.contains('accept') || title.contains('receiv')) {
      return _NotifIconType.accepted;
    }
    if (title.contains('progress')) return _NotifIconType.inProgress;
    if (title.contains('complet') ||
        title.contains('finish') ||
        title.contains('done')) {
      return _NotifIconType.complete;
    }
    if (title.contains('spare') && title.contains('part')) {
      return _NotifIconType.needSpareParts;
    }
    if (title.contains('reject')) return _NotifIconType.rejected;
    if (title.contains('cancel')) return _NotifIconType.cancelled;
    if (title.contains('incomplete') || title.contains('not complete')) {
      return _NotifIconType.notComplete;
    }
    if (title.contains('remind') ||
        title.contains('schedul') ||
        title.contains('maintenance')) {
      return _NotifIconType.reminder;
    }

    return _NotifIconType.general;
  }

  static _NotifIconType? _resolveFromPayload(NotificationEntity notification) {
    final normalizedPayload = NotificationPayloadReader.normalize(
      notification.data,
    );
    final rawType = NotificationPayloadReader.normalizeToken(
      normalizedPayload['type'] ?? normalizedPayload['notification_type'],
    );

    // When the backend sends type=notify_user_status (or similar routing types),
    // the real icon meaning is in the `status` field — resolve that first.
    if (rawType == 'notify_user_status' ||
        rawType == 'technician_change_status' ||
        rawType == 'change_status' ||
        rawType == 'status_update') {
      final statusMatch = _resolveExact(
        NotificationPayloadReader.normalizeToken(normalizedPayload['status']),
      );
      if (statusMatch != null) return statusMatch;
    }

    final exactType = _resolveExact(rawType);
    if (exactType != null) return exactType;

    final candidates = [
      normalizedPayload['type'],
      normalizedPayload['notification_type'],
      normalizedPayload['status'],
    ];

    for (final candidate in candidates) {
      final normalized = NotificationPayloadReader.normalizeToken(candidate);
      if (normalized.isEmpty) continue;

      final exactMatch = _resolveExact(normalized);
      if (exactMatch != null) return exactMatch;

      final fuzzyMatch = _resolveFuzzy(normalized);
      if (fuzzyMatch != null) return fuzzyMatch;
    }

    return null;
  }

  static _NotifIconType? _resolveExact(String value) {
    switch (value) {
      case 'new_order':
      case 'order_created':
      case 'pending':
        return _NotifIconType.pending;
      case 'assign_technician':
      case 'assigned':
      case 'technician_assigned':
      case 'order_assigned':
        return _NotifIconType.assigned;
      case 'arrived':
      case 'technician_arrived':
      case 'on_the_way':
      case 'technician_on_the_way':
        return _NotifIconType.arrived;
      case 'accepted':
      case 'technician_accepted':
      case 'receive_order':
      case 'received_order':
        return _NotifIconType.accepted;
      case 'in_progress':
      case 'technician_in_progress':
      case 'start_work':
      case 'started_work':
        return _NotifIconType.inProgress;
      case 'complete':
      case 'completed':
      case 'technician_completed':
      case 'finish_work':
      case 'finished_work':
      case 'done':
        return _NotifIconType.complete;
      case 'not_complete':
      case 'incomplete':
      case 'technician_not_complete':
      case 'technician_incomplete':
        return _NotifIconType.notComplete;
      case 'need_spare_parts':
      case 'spare_parts':
      case 'needs_spare_parts':
      case 'technician_need_spare_parts':
        return _NotifIconType.needSpareParts;
      case 'rejected':
      case 'reject':
      case 'technician_rejected':
        return _NotifIconType.rejected;
      case 'cancel_order':
      case 'cancelled':
      case 'canceled':
      case 'order_cancelled':
      case 'order_canceled':
        return _NotifIconType.cancelled;
      case 'reminder':
      case 'schedule_reminder':
      case 'maintenance_reminder':
      case 'maintenance':
      case 'maintenance_order':
        return _NotifIconType.reminder;
    }

    return null;
  }

  static _NotifIconType? _resolveFuzzy(String value) {
    if (value.contains('new') && value.contains('order')) {
      return _NotifIconType.pending;
    }
    if (value.contains('arriv') || value.contains('way')) {
      return _NotifIconType.arrived;
    }
    if (value.contains('assign')) return _NotifIconType.assigned;
    if (value.contains('accept') || value.contains('receiv')) {
      return _NotifIconType.accepted;
    }
    if (value.contains('progress')) return _NotifIconType.inProgress;
    if (value.contains('complet') ||
        value.contains('finish') ||
        value.contains('done')) {
      return _NotifIconType.complete;
    }
    if (value.contains('spare') && value.contains('part')) {
      return _NotifIconType.needSpareParts;
    }
    if (value.contains('reject')) return _NotifIconType.rejected;
    if (value.contains('cancel')) return _NotifIconType.cancelled;
    if (value.contains('not_complete') || value.contains('incomplete')) {
      return _NotifIconType.notComplete;
    }
    if (value.contains('remind') ||
        value.contains('schedul') ||
        value.contains('maintenance')) {
      return _NotifIconType.reminder;
    }

    return null;
  }

  static Color _bgColor(_NotifIconType type) {
    switch (type) {
      case _NotifIconType.pending:
        return AppColors.statusPendingBg;
      case _NotifIconType.arrived:
        return AppColors.statusArrivedBg;
      case _NotifIconType.assigned:
        return AppColors.statusAssignedBg;
      case _NotifIconType.accepted:
        return AppColors.statusAcceptedBg;
      case _NotifIconType.inProgress:
        return AppColors.statusInProgressBg;
      case _NotifIconType.complete:
        return AppColors.statusCompleteBg;
      case _NotifIconType.notComplete:
        return AppColors.statusNotCompleteBg;
      case _NotifIconType.needSpareParts:
        return AppColors.statusNeedSparePartsBg;
      case _NotifIconType.rejected:
        return AppColors.statusRejectedBg;
      case _NotifIconType.cancelled:
        return AppColors.statusCancelledBg;
      case _NotifIconType.reminder:
        return AppColors.statusRejectedBg;
      case _NotifIconType.general:
        return AppColors.babyblue;
    }
  }

  static Color _iconColor(_NotifIconType type) {
    switch (type) {
      case _NotifIconType.pending:
        return AppColors.statusPending;
      case _NotifIconType.arrived:
        return AppColors.statusArrived;
      case _NotifIconType.assigned:
        return AppColors.statusAssigned;
      case _NotifIconType.accepted:
        return AppColors.statusAccepted;
      case _NotifIconType.inProgress:
        return AppColors.statusInProgress;
      case _NotifIconType.complete:
        return AppColors.statusComplete;
      case _NotifIconType.notComplete:
        return AppColors.statusNotComplete;
      case _NotifIconType.needSpareParts:
        return AppColors.statusNeedSpareParts;
      case _NotifIconType.rejected:
        return AppColors.statusRejected;
      case _NotifIconType.cancelled:
        return AppColors.statusCancelled;
      case _NotifIconType.reminder:
        return AppColors.statusRejected;
      case _NotifIconType.general:
        return AppColors.primaryColor;
    }
  }

  static IconData _icon(_NotifIconType type) {
    switch (type) {
      case _NotifIconType.pending:
        return Icons.assignment_rounded;
      case _NotifIconType.arrived:
        return Icons.local_shipping_rounded;
      case _NotifIconType.assigned:
        return Icons.person_add_alt_1_rounded;
      case _NotifIconType.accepted:
        return Icons.check_circle_rounded;
      case _NotifIconType.inProgress:
        return Icons.build_rounded;
      case _NotifIconType.complete:
        return Icons.task_alt_rounded;
      case _NotifIconType.notComplete:
        return Icons.pending_actions_rounded;
      case _NotifIconType.needSpareParts:
        return Icons.precision_manufacturing_rounded;
      case _NotifIconType.rejected:
        return Icons.cancel_rounded;
      case _NotifIconType.cancelled:
        return Icons.event_busy_rounded;
      case _NotifIconType.reminder:
        return Icons.calendar_month_rounded;
      case _NotifIconType.general:
        return Icons.notifications_rounded;
    }
  }
}
