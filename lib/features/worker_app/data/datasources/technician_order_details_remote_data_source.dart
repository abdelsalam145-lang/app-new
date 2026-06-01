import 'package:asemaa_elkoon/core/constants/api_endpoints.dart';
import 'package:asemaa_elkoon/core/network/dio_client.dart';
import 'package:asemaa_elkoon/features/order_details/data/datasources/order_details_remote_data_source.dart';
import 'package:asemaa_elkoon/features/order_details/data/models/order_details_model.dart';
import 'package:asemaa_elkoon/features/order_details/domain/entities/order_details_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/data/datasources/technician_order_step_local_data_source.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:dio/dio.dart';

class TechnicianOrderDetailsRemoteDataSourceImpl
    extends OrderDetailsRemoteDataSourceImpl {
  final TechnicianOrderStepLocalDataSource _stepLocalDataSource;

  TechnicianOrderDetailsRemoteDataSourceImpl({
    Dio? dio,
    TechnicianOrderStepLocalDataSource? stepLocalDataSource,
  }) : _stepLocalDataSource =
           stepLocalDataSource ?? _NoopTechnicianOrderStepLocalDataSource(),
       super(
         dio: dio ?? DioClient.instance,
         urlFactory: ApiEndpoints.technicianOrderById,
         errorLogName: 'TechnicianOrderDetailsRemoteDataSource',
         usePost: false,
       );

  @override
  Future<OrderDetailsModel> getOrderDetails(int orderId) async {
    final order = await super.getOrderDetails(orderId);
    final cachedStatus = _stepLocalDataSource.getStep(orderId);
    final resolvedOrder = cachedStatus == null
        ? order
        : order.copyWith(status: _toOrderDetailsStatus(cachedStatus));
    await _stepLocalDataSource.saveStep(
      orderId: orderId,
      status: _toTechnicianOrderStatus(resolvedOrder.status),
    );
    return resolvedOrder;
  }

  OrderDetailsStatus _toOrderDetailsStatus(TechnicianOrderStatus status) {
    switch (status) {
      case TechnicianOrderStatus.pending:
        return OrderDetailsStatus.pending;
      case TechnicianOrderStatus.assigned:
        return OrderDetailsStatus.assigned;
      case TechnicianOrderStatus.accepted:
        return OrderDetailsStatus.accepted;
      case TechnicianOrderStatus.arrived:
        return OrderDetailsStatus.arrived;
      case TechnicianOrderStatus.inProgress:
        return OrderDetailsStatus.inProgress;
      case TechnicianOrderStatus.complete:
        return OrderDetailsStatus.complete;
      case TechnicianOrderStatus.notComplete:
        return OrderDetailsStatus.notComplete;
      case TechnicianOrderStatus.needSpareParts:
        return OrderDetailsStatus.needSpareParts;
      case TechnicianOrderStatus.rejected:
        return OrderDetailsStatus.rejected;
      case TechnicianOrderStatus.cancelled:
        return OrderDetailsStatus.cancelled;
    }
  }

  TechnicianOrderStatus _toTechnicianOrderStatus(OrderDetailsStatus status) {
    switch (status) {
      case OrderDetailsStatus.pending:
        return TechnicianOrderStatus.pending;
      case OrderDetailsStatus.assigned:
        return TechnicianOrderStatus.assigned;
      case OrderDetailsStatus.accepted:
        return TechnicianOrderStatus.accepted;
      case OrderDetailsStatus.arrived:
        return TechnicianOrderStatus.arrived;
      case OrderDetailsStatus.inProgress:
        return TechnicianOrderStatus.inProgress;
      case OrderDetailsStatus.complete:
        return TechnicianOrderStatus.complete;
      case OrderDetailsStatus.notComplete:
        return TechnicianOrderStatus.notComplete;
      case OrderDetailsStatus.needSpareParts:
        return TechnicianOrderStatus.needSpareParts;
      case OrderDetailsStatus.rejected:
        return TechnicianOrderStatus.rejected;
      case OrderDetailsStatus.cancelled:
        return TechnicianOrderStatus.cancelled;
      case OrderDetailsStatus.unknown:
        return TechnicianOrderStatus.pending;
    }
  }
}

class _NoopTechnicianOrderStepLocalDataSource
    implements TechnicianOrderStepLocalDataSource {
  @override
  TechnicianOrderStatus? getStep(int orderId) => null;

  @override
  Future<void> saveStep({
    required int orderId,
    required TechnicianOrderStatus status,
  }) async {}
}
