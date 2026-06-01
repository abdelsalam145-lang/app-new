import 'dart:async';

import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/change_phone_usecase.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/confirm_change_phone_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'change_phone_state.dart';

class ChangePhoneCubit extends Cubit<ChangePhoneState> {
  final ChangePhoneUseCase _changePhone;
  final ConfirmChangePhoneUseCase _confirmChangePhone;

  ChangePhoneCubit({
    required ChangePhoneUseCase changePhone,
    required ConfirmChangePhoneUseCase confirmChangePhone,
  }) : _changePhone = changePhone,
       _confirmChangePhone = confirmChangePhone,
       super(const ChangePhoneState.initial());

  final StreamController<ChangePhoneEffect> _effectsController =
      StreamController<ChangePhoneEffect>.broadcast();

  Stream<ChangePhoneEffect> get effects => _effectsController.stream;

  void _safeEmit(ChangePhoneState state) {
    if (!isClosed) emit(state);
  }

  void _emitEffect(ChangePhoneEffect effect) {
    if (!_effectsController.isClosed) _effectsController.add(effect);
  }

  Future<void> sendCode(String changedPhone) async {
    _safeEmit(state.copyWith(isSendingCode: true));
    try {
      await _changePhone(changedPhone);
      _safeEmit(state.copyWith(isSendingCode: false));
      _emitEffect(const ChangePhoneCodeSent());
    } on AppException catch (e) {
      _safeEmit(state.copyWith(isSendingCode: false));
      _emitEffect(
        ChangePhoneFailed(
          e.message.isNotEmpty
              ? e.message
              : AppErrorMessages.resolve(AppErrorMessageKey.phoneCodeSend),
        ),
      );
    } catch (_) {
      _safeEmit(state.copyWith(isSendingCode: false));
      _emitEffect(
        ChangePhoneFailed(
          AppErrorMessages.resolve(AppErrorMessageKey.phoneCodeSend),
        ),
      );
    }
  }

  Future<void> confirmCode(String changedPhone, String code) async {
    _safeEmit(state.copyWith(isConfirming: true));
    try {
      await _confirmChangePhone(changedPhone, code);
      _safeEmit(state.copyWith(isConfirming: false));
      _emitEffect(const ChangePhoneConfirmed());
    } on AppException catch (e) {
      _safeEmit(state.copyWith(isConfirming: false));
      _emitEffect(
        ChangePhoneFailed(
          e.message.isNotEmpty
              ? e.message
              : AppErrorMessages.resolve(AppErrorMessageKey.phoneCodeConfirm),
        ),
      );
    } catch (_) {
      _safeEmit(state.copyWith(isConfirming: false));
      _emitEffect(
        ChangePhoneFailed(
          AppErrorMessages.resolve(AppErrorMessageKey.phoneCodeConfirm),
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _effectsController.close();
    return super.close();
  }
}
