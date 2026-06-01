import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_form_type.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_work_media.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_end_work_outcome.dart';
import 'package:equatable/equatable.dart';

class TechnicianWorkFormDraft extends Equatable {
  final int orderId;
  final TechnicianWorkFormType formType;
  final List<TechnicianWorkMediaEntity> mediaFiles;
  final TechnicianEndWorkOutcome? outcome;
  final String report;
  final String reason;
  final String spareParts;
  final DateTime updatedAt;

  const TechnicianWorkFormDraft({
    required this.orderId,
    required this.formType,
    required this.mediaFiles,
    required this.updatedAt,
    this.outcome,
    this.report = '',
    this.reason = '',
    this.spareParts = '',
  });

  factory TechnicianWorkFormDraft.empty({
    required int orderId,
    required TechnicianWorkFormType formType,
  }) {
    return TechnicianWorkFormDraft(
      orderId: orderId,
      formType: formType,
      mediaFiles: const [],
      updatedAt: DateTime.now(),
    );
  }

  factory TechnicianWorkFormDraft.fromJson(Map<String, dynamic> json) {
    final rawMedia = json['mediaFiles'];
    final parsedOutcome = technicianEndWorkOutcomeFromStorageValue(
      json['outcome'] as String?,
    );
    return TechnicianWorkFormDraft(
      orderId: (json['orderId'] as num?)?.toInt() ?? 0,
      formType: TechnicianWorkFormType.fromStorageKey(
        json['formType'] as String?,
      ),
      mediaFiles: rawMedia is List
          ? rawMedia
                .whereType<Map>()
                .map(
                  (item) => TechnicianWorkMediaEntity.fromJson(
                    Map<String, dynamic>.from(item),
                  ),
                )
                .where((item) => item.path.trim().isNotEmpty)
                .toList(growable: false)
          : const [],
      outcome:
          parsedOutcome ??
          technicianEndWorkOutcomeFromLegacyCompletion(
            json['isComplete'] as bool?,
          ),
      report: (json['report'] as String?) ?? '',
      reason: (json['reason'] as String?) ?? '',
      spareParts: (json['spareParts'] as String?) ?? '',
      updatedAt:
          DateTime.tryParse((json['updatedAt'] as String?) ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'formType': formType.storageKey,
      'mediaFiles': mediaFiles.map((item) => item.toJson()).toList(),
      'outcome': outcome?.storageValue,
      'report': report,
      'reason': reason,
      'spareParts': spareParts,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  TechnicianWorkFormDraft copyWith({
    List<TechnicianWorkMediaEntity>? mediaFiles,
    Object? outcome = _sentinel,
    String? report,
    String? reason,
    String? spareParts,
    DateTime? updatedAt,
  }) {
    return TechnicianWorkFormDraft(
      orderId: orderId,
      formType: formType,
      mediaFiles: mediaFiles ?? this.mediaFiles,
      outcome: identical(outcome, _sentinel)
          ? this.outcome
          : outcome as TechnicianEndWorkOutcome?,
      report: report ?? this.report,
      reason: reason ?? this.reason,
      spareParts: spareParts ?? this.spareParts,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    orderId,
    formType,
    mediaFiles,
    outcome,
    report,
    reason,
    spareParts,
    updatedAt,
  ];
}

const _sentinel = Object();
