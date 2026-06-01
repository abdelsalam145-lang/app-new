import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/assign_worker_usecase.dart';
import 'package:asemaa_elkoon/features/admin_app/domain/usecases/get_available_workers_usecase.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/assign_technician_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AssignTechnicianCubit extends Cubit<AssignTechnicianState> {
  final GetAvailableWorkersUseCase _getWorkers;
  final AssignWorkerUseCase _assignWorker;

  AssignTechnicianCubit({
    required GetAvailableWorkersUseCase getWorkers,
    required AssignWorkerUseCase assignWorker,
  }) : _getWorkers = getWorkers,
       _assignWorker = assignWorker,
       super(AssignTechnicianInitial());

  String _readableMessage(Object error, AppErrorMessageKey fallbackKey) {
    if (error is AppException && error.message.isNotEmpty) {
      return error.message;
    }
    return AppErrorMessages.resolve(fallbackKey);
  }

  Future<void> loadWorkers(String managerCity) async {
    emit(AssignTechnicianLoading());
    try {
      final workers = await _getWorkers();
      final normalizedCity = managerCity.trim().toLowerCase();
      final filtered = normalizedCity.isEmpty
          ? workers
          : workers
                .where((w) => w.city.trim().toLowerCase() == normalizedCity)
                .toList();
      emit(AssignTechnicianLoaded(workers: filtered));
    } catch (e) {
      emit(
        AssignTechnicianFetchError(
          _readableMessage(e, AppErrorMessageKey.managerTechniciansLoad),
        ),
      );
    }
  }

  Future<void> assign({required int orderId, required int workerId}) async {
    final current = state;
    if (current is! AssignTechnicianLoaded) return;

    emit(
      AssignTechnicianLoaded(workers: current.workers, busyWorkerId: workerId),
    );
    try {
      await _assignWorker(orderId, workerId);
      emit(AssignTechnicianDone());
    } catch (e) {
      emit(
        AssignTechnicianLoaded(
          workers: current.workers,
          assignError: _readableMessage(
            e,
            AppErrorMessageKey.managerAssignTechnician,
          ),
        ),
      );
    }
  }
}
