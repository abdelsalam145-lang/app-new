import 'package:asemaa_elkoon/features/settings/domain/entities/support_info.dart';
import 'package:equatable/equatable.dart';

enum SupportStatus { initial, loading, success, failure }

class SupportState extends Equatable {
  final SupportStatus status;
  final SupportInfo? info;
  final String? errorMessage;

  const SupportState({
    this.status = SupportStatus.initial,
    this.info,
    this.errorMessage,
  });

  const SupportState.initial() : this();

  SupportState copyWith({
    SupportStatus? status,
    SupportInfo? info,
    String? errorMessage,
    bool clearInfo = false,
    bool clearErrorMessage = false,
  }) {
    return SupportState(
      status: status ?? this.status,
      info: clearInfo ? null : (info ?? this.info),
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, info, errorMessage];
}
