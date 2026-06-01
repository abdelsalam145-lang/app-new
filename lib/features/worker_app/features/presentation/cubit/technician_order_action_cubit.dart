import 'package:asemaa_elkoon/core/error/app_error_messages.dart';
import 'package:asemaa_elkoon/core/error/app_exception.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_order_step_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/update_technician_order_status_params.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/usecases/update_technician_order_status_usecase.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_order_action_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianOrderActionCubit extends Cubit<TechnicianOrderActionState> {
  final UpdateTechnicianOrderStatusUseCase _updateTaskStatus;
  final TechnicianOrderStepLocalDataSource _stepLocalDataSource;

  TechnicianOrderActionCubit({
    required UpdateTechnicianOrderStatusUseCase updateTaskStatus,
    required TechnicianOrderStepLocalDataSource stepLocalDataSource,
  }) : _updateTaskStatus = updateTaskStatus,
       _stepLocalDataSource = stepLocalDataSource,
       super(const TechnicianOrderActionIdle());

  Future<void> submit(UpdateTechnicianOrderStatusParams params) async {
    debugPrint(
      '[ActionCubit] submit — orderId=${params.orderId}, status=${params.status}, imagesBefore=${params.imagesBefore.length}, imagesAfter=${params.imagesAfter.length}',
    );
    if (isClosed) return;
    emit(const TechnicianOrderActionSubmitting());

    try {
      await _updateTaskStatus(params);
      await _stepLocalDataSource.saveStep(
        orderId: params.orderId,
        status: params.status,
      );
      debugPrint('[ActionCubit] API call succeeded → emitting Success');
      if (isClosed) return;
      emit(TechnicianOrderActionSuccess(params.status));
    } on AppException catch (e) {
      debugPrint('[ActionCubit] AppException → "${e.message}"');
      if (isClosed) return;
      emit(TechnicianOrderActionFailure(e.message));
    } catch (e) {
      debugPrint('[ActionCubit] unexpected error → $e');
      if (isClosed) return;
      emit(
        TechnicianOrderActionFailure(
          AppErrorMessages.resolve(AppErrorMessageKey.generic),
        ),
      );
    }
  }

  void reset() {
    if (isClosed) return;
    emit(const TechnicianOrderActionIdle());
  }
}
