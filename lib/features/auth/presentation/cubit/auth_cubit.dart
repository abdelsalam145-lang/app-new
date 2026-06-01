import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/login_usecase.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/logout_usecase.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/register_usecase.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:asemaa_elkoon/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _loginUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResendOtpUseCase _resendOtpUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;

  AuthCubit({
    required LoginUseCase loginUseCase,
    required VerifyOtpUseCase verifyOtpUseCase,
    required ResendOtpUseCase resendOtpUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
  }) : _loginUseCase = loginUseCase,
       _verifyOtpUseCase = verifyOtpUseCase,
       _resendOtpUseCase = resendOtpUseCase,
       _registerUseCase = registerUseCase,
       _logoutUseCase = logoutUseCase,
       super(const AuthInitial());

  Future<void> register(UserEntity params) async {
    emit(const AuthLoading());
    try {
      final user = await _registerUseCase(params);
      await _loginUseCase(phoneNumber: params.phoneNumber);
      emit(RegisterSuccess(user: user));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> sendOtp(String phoneNumber) async {
    emit(const AuthLoading());
    try {
      await _loginUseCase(phoneNumber: phoneNumber);
      emit(OtpSentSuccess(phoneNumber: phoneNumber));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> verifyOtp({
    required String phoneNumber,
    required String otpCode,
  }) async {
    emit(const AuthLoading());
    try {
      final session = await _verifyOtpUseCase(
        phoneNumber: phoneNumber,
        otpCode: otpCode,
      );
      emit(OtpVerified(session: session));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> logout() async {
    await _logoutUseCase();
    emit(const LoggedOut());
  }

  Future<void> resendOtp(String phoneNumber) async {
    emit(const AuthLoading());
    try {
      await _resendOtpUseCase(phoneNumber: phoneNumber);
      emit(const OtpResent());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }
}
