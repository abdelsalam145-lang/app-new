import 'dart:async';
import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/delete_profile_usecase.dart';
import 'package:asemaa_elkoon/features/profile/domain/entities/update_profile_params.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:asemaa_elkoon/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetProfileUseCase _getProfile;
  final UpdateProfileUseCase _updateProfile;
  final DeleteProfileUseCase _deleteProfile;

  ProfileCubit({
    required GetProfileUseCase getProfile,
    required UpdateProfileUseCase updateProfile,
    required DeleteProfileUseCase deleteProfile,
  }) : _getProfile = getProfile,
       _updateProfile = updateProfile,
       _deleteProfile = deleteProfile,
       super(const ProfileState.initial());

  final StreamController<ProfileEffect> _effectsController =
      StreamController<ProfileEffect>.broadcast();

  Stream<ProfileEffect> get effects => _effectsController.stream;

  void _safeEmit(ProfileState state) {
    if (!isClosed) emit(state);
  }

  void _emitEffect(ProfileEffect effect) {
    if (!_effectsController.isClosed) _effectsController.add(effect);
  }

  String _safeMessage(AppException e) => e.message.isNotEmpty
      ? e.message
      : AppErrorMessages.resolve(AppErrorMessageKey.generic);

  Future<void> loadProfile() async {
    _safeEmit(state.copyWith(isLoading: true));
    try {
      final user = await _getProfile();
      _safeEmit(
        state.copyWith(user: user, isLoading: false, hasLoadedOnce: true),
      );
    } on AppException catch (e) {
      _safeEmit(state.copyWith(isLoading: false, hasLoadedOnce: true));
      _emitEffect(
        ProfileOperationFailed(
          operation: ProfileOperation.load,
          message: _safeMessage(e),
        ),
      );
    } catch (_) {
      _safeEmit(state.copyWith(isLoading: false, hasLoadedOnce: true));
      _emitEffect(
        ProfileOperationFailed(
          operation: ProfileOperation.load,
          message: AppErrorMessages.resolve(AppErrorMessageKey.profileLoad),
        ),
      );
    }
  }

  Future<void> updateProfile(UpdateProfileParams params) async {
    _safeEmit(state.copyWith(isLoading: true));
    try {
      final user = await _updateProfile(params);
      _safeEmit(state.copyWith(user: user, isLoading: false));
      _emitEffect(const ProfileUpdatedSuccessfully());
    } on AppException catch (e) {
      _safeEmit(state.copyWith(isLoading: false));
      _emitEffect(
        ProfileOperationFailed(
          operation: ProfileOperation.update,
          message: _safeMessage(e),
        ),
      );
    } catch (_) {
      _safeEmit(state.copyWith(isLoading: false));
      _emitEffect(
        ProfileOperationFailed(
          operation: ProfileOperation.update,
          message: AppErrorMessages.resolve(AppErrorMessageKey.profileUpdate),
        ),
      );
    }
  }

  Future<void> deleteProfile() async {
    if (state.isDeleteLoading || state.user == null) return;

    _safeEmit(state.copyWith(isDeleteLoading: true));
    try {
      await _deleteProfile();
      _safeEmit(state.copyWith(isDeleteLoading: false, clearUser: true));
      _emitEffect(const ProfileDeletedSuccessfully());
    } on AppException catch (e) {
      _safeEmit(state.copyWith(isDeleteLoading: false));
      _emitEffect(
        ProfileOperationFailed(
          operation: ProfileOperation.delete,
          message: _safeMessage(e),
        ),
      );
    } catch (_) {
      _safeEmit(state.copyWith(isDeleteLoading: false));
      _emitEffect(
        ProfileOperationFailed(
          operation: ProfileOperation.delete,
          message: AppErrorMessages.resolve(AppErrorMessageKey.profileDelete),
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
