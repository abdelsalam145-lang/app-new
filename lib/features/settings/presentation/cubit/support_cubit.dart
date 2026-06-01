import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/settings/domain/usecases/get_support_usecase.dart';
import 'package:asemaa_elkoon/features/settings/presentation/cubit/support_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SupportCubit extends Cubit<SupportState> {
  final GetSupportUseCase _getSupport;

  SupportCubit({required GetSupportUseCase getSupport})
    : _getSupport = getSupport,
      super(const SupportState.initial());

  Future<void> load() async {
    emit(
      state.copyWith(
        status: SupportStatus.loading,
        clearInfo: true,
        clearErrorMessage: true,
      ),
    );

    try {
      final info = await _getSupport();
      emit(
        state.copyWith(
          status: SupportStatus.success,
          info: info,
          clearErrorMessage: true,
        ),
      );
    } on AppException catch (e) {
      emit(
        state.copyWith(
          status: SupportStatus.failure,
          errorMessage: e.message.isNotEmpty
              ? e.message
              : AppErrorMessages.resolve(
                  AppErrorMessageKey.settingsContentLoad,
                ),
          clearInfo: true,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: SupportStatus.failure,
          errorMessage: AppErrorMessages.resolve(
            AppErrorMessageKey.settingsContentLoad,
          ),
          clearInfo: true,
        ),
      );
    }
  }
}
