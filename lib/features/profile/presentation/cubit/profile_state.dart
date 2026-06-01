import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';

enum ProfileOperation { load, update, delete }

class ProfileState extends Equatable {
  final UserEntity? user;
  final bool isLoading;
  final bool isDeleteLoading;
  final bool hasLoadedOnce;

  const ProfileState({
    this.user,
    this.isLoading = false,
    this.isDeleteLoading = false,
    this.hasLoadedOnce = false,
  });

  const ProfileState.initial() : this();

  ProfileState copyWith({
    UserEntity? user,
    bool clearUser = false,
    bool? isLoading,
    bool? isDeleteLoading,
    bool? hasLoadedOnce,
  }) {
    return ProfileState(
      user: clearUser ? null : (user ?? this.user),
      isLoading: isLoading ?? this.isLoading,
      isDeleteLoading: isDeleteLoading ?? this.isDeleteLoading,
      hasLoadedOnce: hasLoadedOnce ?? this.hasLoadedOnce,
    );
  }

  @override
  List<Object?> get props => [user, isLoading, isDeleteLoading, hasLoadedOnce];
}

sealed class ProfileEffect {
  const ProfileEffect();
}

class ProfileOperationFailed extends ProfileEffect {
  final ProfileOperation operation;
  final String message;

  const ProfileOperationFailed({
    required this.operation,
    required this.message,
  });
}

class ProfileUpdatedSuccessfully extends ProfileEffect {
  const ProfileUpdatedSuccessfully();
}

class ProfileDeletedSuccessfully extends ProfileEffect {
  const ProfileDeletedSuccessfully();
}
