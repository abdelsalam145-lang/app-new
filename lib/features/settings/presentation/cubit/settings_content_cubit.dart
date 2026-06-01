import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/settings/domain/usecases/get_policy_usecase.dart';
import 'package:asemaa_elkoon/features/settings/domain/usecases/get_terms_usecase.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/settings_content_state.dart';
import 'package:asemaa_elkoon/features/settings/presentation/models/settings_content_type.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsContentCubit extends Cubit<SettingsContentState> {
  final GetTermsUseCase _getTerms;
  final GetPolicyUseCase _getPolicy;

  SettingsContentCubit({
    required GetTermsUseCase getTerms,
    required GetPolicyUseCase getPolicy,
  }) : _getTerms = getTerms,
       _getPolicy = getPolicy,
       super(const SettingsContentState.initial());

  Future<void> load(SettingsContentType type) async {
    emit(
      state.copyWith(
        status: SettingsContentStatus.loading,
        type: type,
        clearContent: true,
        clearErrorMessage: true,
      ),
    );

    try {
      final content = (await _fetchContent(type)).trim();
      if (content.isEmpty) {
        emit(
          state.copyWith(
            status: SettingsContentStatus.failure,
            type: type,
            errorMessage: AppErrorMessages.resolve(
              AppErrorMessageKey.settingsContentLoad,
            ),
            clearContent: true,
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          status: SettingsContentStatus.success,
          type: type,
          content: content,
          clearErrorMessage: true,
        ),
      );
    } on AppException catch (e) {
      emit(
        state.copyWith(
          status: SettingsContentStatus.failure,
          type: type,
          errorMessage: e.message.isNotEmpty
              ? e.message
              : AppErrorMessages.resolve(
                  AppErrorMessageKey.settingsContentLoad,
                ),
          clearContent: true,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: SettingsContentStatus.failure,
          type: type,
          errorMessage: AppErrorMessages.resolve(
            AppErrorMessageKey.settingsContentLoad,
          ),
          clearContent: true,
        ),
      );
    }
  }

  Future<String> _fetchContent(SettingsContentType type) {
    switch (type) {
      case SettingsContentType.termsOfUse:
        return _getTerms();
      case SettingsContentType.privacyPolicy:
        return _getPolicy();
    }
  }
}
