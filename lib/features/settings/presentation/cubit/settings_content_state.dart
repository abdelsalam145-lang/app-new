import 'package:asemaa_elkoon/features/settings/presentation/models/settings_content_type.dart';
import 'package:equatable/equatable.dart';

enum SettingsContentStatus { initial, loading, success, failure }

class SettingsContentState extends Equatable {
  final SettingsContentStatus status;
  final SettingsContentType? type;
  final String content;
  final String? errorMessage;

  const SettingsContentState({
    this.status = SettingsContentStatus.initial,
    this.type,
    this.content = '',
    this.errorMessage,
  });

  const SettingsContentState.initial() : this();

  SettingsContentState copyWith({
    SettingsContentStatus? status,
    SettingsContentType? type,
    String? content,
    String? errorMessage,
    bool clearContent = false,
    bool clearErrorMessage = false,
  }) {
    return SettingsContentState(
      status: status ?? this.status,
      type: type ?? this.type,
      content: clearContent ? '' : (content ?? this.content),
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, type, content, errorMessage];
}
