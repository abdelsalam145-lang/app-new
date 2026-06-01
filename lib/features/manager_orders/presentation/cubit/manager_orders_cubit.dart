import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/merge_manager_orders.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/usecases/get_manager_active_orders_usecase.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/usecases/get_manager_orders_usecase.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/manager_orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManagerOrdersCubit extends Cubit<ManagerOrdersState> {
  final GetManagerOrdersUseCase _getOrders;
  final GetManagerActiveOrdersUseCase _getActiveOrders;

  ManagerOrdersCubit({
    required GetManagerOrdersUseCase getOrders,
    required GetManagerActiveOrdersUseCase getActiveOrders,
  }) : _getOrders = getOrders,
       _getActiveOrders = getActiveOrders,
       super(const ManagerOrdersLoading());

  Future<void> fetchOrders() async {
    if (isClosed) return;
    emit(const ManagerOrdersLoading());

    try {
      final results = await Future.wait([_getOrders(), _getActiveOrders()]);
      final orders = mergeManagerOrders([...results[0], ...results[1]]);
      if (isClosed) return;
      emit(ManagerOrdersLoaded(orders));
    } on AppException catch (e) {
      if (isClosed) return;
      emit(ManagerOrdersError(e.message));
    } catch (_) {
      if (isClosed) return;
      emit(
        ManagerOrdersError(
          AppErrorMessages.resolve(AppErrorMessageKey.managerOrdersLoad),
        ),
      );
    }
  }
}
