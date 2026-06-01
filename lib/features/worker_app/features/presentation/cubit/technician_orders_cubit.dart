import 'dart:developer';

import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/usecases/get_technician_orders_usecase.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianOrdersCubit extends Cubit<TechnicianOrdersState> {
  final GetTechnicianOrdersUseCase _getOrders;
  bool _isFetching = false;

  TechnicianOrdersCubit({required GetTechnicianOrdersUseCase getOrders})
    : _getOrders = getOrders,
      super(const TechnicianOrdersLoading());

  Future<void> fetchOrders() async {
    if (isClosed || _isFetching) {
      log(
        'fetchOrders skipped isClosed=$isClosed isFetching=$_isFetching',
        name: 'TechnicianOrdersCubit',
      );
      return;
    }

    _isFetching = true;
    log('fetchOrders started', name: 'TechnicianOrdersCubit');
    emit(const TechnicianOrdersLoading());

    try {
      final orders = await _getOrders();
      if (isClosed) return;
      log(
        'fetchOrders success count=${orders.length}',
        name: 'TechnicianOrdersCubit',
      );
      emit(TechnicianOrdersLoaded(orders));
    } on AppException catch (e) {
      if (isClosed) return;
      log(
        'fetchOrders app exception message=${e.message}',
        name: 'TechnicianOrdersCubit',
      );
      emit(TechnicianOrdersError(e.message));
    } catch (e, stackTrace) {
      if (isClosed) return;
      log(
        'fetchOrders unexpected error=$e',
        name: 'TechnicianOrdersCubit',
        stackTrace: stackTrace,
      );
      emit(
        TechnicianOrdersError(
          AppErrorMessages.resolve(AppErrorMessageKey.technicianOrdersLoad),
        ),
      );
    } finally {
      _isFetching = false;
    }
  }
}
