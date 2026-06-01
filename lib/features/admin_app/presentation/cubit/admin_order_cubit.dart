import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/entities/worker_summary_entity.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/accept_order_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/assign_worker_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/get_available_workers_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/get_order_queue_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/reject_order_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/presentation/cubit/admin_order_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdminOrderCubit extends Cubit<AdminOrderState> {
  final GetOrderQueueUseCase _getOrderQueue;
  final AssignWorkerUseCase _assignWorker;
  final GetAvailableWorkersUseCase _getAvailableWorkers;
  final AcceptOrderUseCase _acceptOrder;
  final RejectOrderUseCase _rejectOrder;

  AdminOrderCubit({
    required GetOrderQueueUseCase getOrderQueue,
    required AssignWorkerUseCase assignWorker,
    required GetAvailableWorkersUseCase getAvailableWorkers,
    required AcceptOrderUseCase acceptOrder,
    required RejectOrderUseCase rejectOrder,
  }) : _getOrderQueue = getOrderQueue,
       _assignWorker = assignWorker,
       _getAvailableWorkers = getAvailableWorkers,
       _acceptOrder = acceptOrder,
       _rejectOrder = rejectOrder,
       super(const AdminOrderInitial());

  String _readableMessage(Object error, AppErrorMessageKey fallbackKey) {
    if (error is AppException && error.message.isNotEmpty) {
      return error.message;
    }
    return AppErrorMessages.resolve(fallbackKey);
  }

  Future<void> loadOrders() async {
    emit(const AdminOrderLoading());
    try {
      final orders = await _getOrderQueue();
      emit(AdminOrderLoaded(orders));
    } catch (e) {
      emit(
        AdminOrderError(
          _readableMessage(e, AppErrorMessageKey.managerOrdersLoad),
        ),
      );
    }
  }

  Future<void> assignWorker(int orderId, int workerId) async {
    final current = state;
    if (current is! AdminOrderLoaded) return;

    emit(
      AdminOrderAssigning(orders: current.orders, assigningOrderId: orderId),
    );
    try {
      await _assignWorker(orderId, workerId);
      await loadOrders();
    } catch (e) {
      emit(AdminOrderLoaded(current.orders));
      emit(
        AdminOrderError(
          _readableMessage(e, AppErrorMessageKey.managerAssignTechnician),
        ),
      );
    }
  }

  Future<List<WorkerSummaryEntity>> loadAvailableWorkers() async {
    try {
      return await _getAvailableWorkers();
    } catch (e) {
      if (e is AppException) rethrow;
      throw AppException.localized(AppErrorMessageKey.managerTechniciansLoad);
    }
  }

  Future<void> acceptOrder(int orderId) async {
    final current = state;
    if (current is! AdminOrderLoaded) return;

    emit(
      AdminOrderAccepting(orders: current.orders, acceptingOrderId: orderId),
    );
    try {
      await _acceptOrder(orderId);
      await loadOrders();
    } catch (e) {
      emit(AdminOrderLoaded(current.orders));
      emit(
        AdminOrderError(
          _readableMessage(e, AppErrorMessageKey.managerAcceptOrder),
        ),
      );
    }
  }

  Future<void> rejectOrder(int orderId) async {
    final current = state;
    if (current is! AdminOrderLoaded) return;

    emit(
      AdminOrderRejecting(orders: current.orders, rejectingOrderId: orderId),
    );
    try {
      await _rejectOrder(orderId);
      await loadOrders();
    } catch (e) {
      emit(AdminOrderLoaded(current.orders));
      emit(
        AdminOrderError(
          _readableMessage(e, AppErrorMessageKey.managerRejectOrder),
        ),
      );
    }
  }
}
