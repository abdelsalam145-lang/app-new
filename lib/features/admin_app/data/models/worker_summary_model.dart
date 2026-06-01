import 'package:asemaa_elkoon/features/admin_app/domain/entities/worker_summary_entity.dart';

class WorkerSummaryModel extends WorkerSummaryEntity {
  const WorkerSummaryModel({
    required super.id,
    required super.name,
    required super.phone,
    required super.city,
    required super.imageUrl,
    required super.isAvailable,
    required super.activeTaskCount,
    super.averageRate,
  });

  factory WorkerSummaryModel.fromJson(Map<String, dynamic> json) =>
      WorkerSummaryModel(
        id: _asInt(json['id']) ?? 0,
        name: (json['name'] as String? ?? '').trim(),
        phone: (json['phone'] as String? ?? '').trim(),
        city: (json['city'] as String? ?? '').trim(),
        imageUrl: (json['image'] as String?)?.trim(),
        isAvailable: json['is_available'] as bool? ?? true,
        activeTaskCount: _asInt(json['active_task_count']) ?? 0,
        averageRate: double.tryParse(json['average_rate']?.toString() ?? ''),
      );

  static int? _asInt(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value.trim());
    return null;
  }
}
