import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/home_data_entity.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
import 'package:asemaa_elkoon/features/home/presentation/utils/home_visible_orders.dart';
import 'package:equatable/equatable.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final HomeDataEntity homeData;
  final UserEntity? profile;
  final List<OrderEntity> recentVisibleOrders;

  HomeLoaded({required this.homeData, this.profile})
    : recentVisibleOrders = List<OrderEntity>.unmodifiable(
        visibleHomeOrders(homeData.orders).take(3),
      );

  @override
  List<Object?> get props => [homeData, profile];
}

class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});

  @override
  List<Object?> get props => [message];
}
