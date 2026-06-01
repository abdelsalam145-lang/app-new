import 'package:asemaa_elkoon/features/auth/domain/entities/auth_session_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class OtpSentSuccess extends AuthState {
  final String phoneNumber;

  const OtpSentSuccess({required this.phoneNumber});

  @override
  List<Object?> get props => [phoneNumber];
}

class OtpResent extends AuthState {
  const OtpResent();
}

class OtpVerified extends AuthState {
  final AuthSessionEntity session;

  const OtpVerified({required this.session});

  @override
  List<Object?> get props => [session];
}

class RegisterSuccess extends AuthState {
  final UserEntity user;

  const RegisterSuccess({required this.user});

  @override
  List<Object?> get props => [user];
}

class AuthError extends AuthState {
  final String message;

  const AuthError({required this.message});

  @override
  List<Object?> get props => [message];
}

class LoggedOut extends AuthState {
  const LoggedOut();
}
