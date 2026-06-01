import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_cubit.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/cubit/order_details_state.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_error_view.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/widgets/order_details_skeleton.dart';
import 'package:asemaa_elkoon/features/widgets/custom_appbar.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_status.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_order_action_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_order_action_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/technician_flow_tags.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_order_details_loaded_view.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianOrderDetailsScreen extends StatelessWidget {
  final int orderId;

  const TechnicianOrderDetailsScreen({super.key, required this.orderId});

  static Route<bool> route({required int orderId}) {
    return MaterialPageRoute<bool>(
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => di.sl<OrderDetailsCubit>(
              instanceName: technicianOrderDetailsTag,
            )..fetchOrderDetails(orderId),
          ),
          BlocProvider(create: (_) => di.sl<TechnicianOrderActionCubit>()),
        ],
        child: TechnicianOrderDetailsScreen(orderId: orderId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final loc = AppLocalizations.of(context)!;

    return BlocListener<TechnicianOrderActionCubit, TechnicianOrderActionState>(
      listener: (ctx, state) {
        if (state is TechnicianOrderActionFailure) {
          AppSnackBar.error(ctx, state.message);
          ctx.read<TechnicianOrderActionCubit>().reset();
          return;
        }
        if (state is TechnicianOrderActionSuccess) {
          AppSnackBar.success(ctx, loc.technician_status_updated);
          if (_shouldCloseAfterUpdate(state.status)) {
            ctx.read<TechnicianOrderActionCubit>().reset();
            Navigator.of(ctx).maybePop(true);
            return;
          }
          ctx.read<OrderDetailsCubit>().fetchOrderDetails(orderId);
          ctx.read<TechnicianOrderActionCubit>().reset();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          title: Text(
            loc.order_details_title,
            style: CustomFont.cairoBold(
              color: AppColors.primaryColor,
              fontSize: SizeConfig.h(18),
            ),
          ),
          onBackPressed: () => Navigator.of(context).maybePop(false),
        ),
        body: BlocBuilder<OrderDetailsCubit, OrderDetailsState>(
          builder: (context, state) {
            if (state is OrderDetailsLoading) {
              return const OrderDetailsSkeleton();
            }
            if (state is OrderDetailsError) {
              return OrderDetailsErrorView(
                message: state.message,
                showRetry: state.canRetry,
                onRetry: () => context
                    .read<OrderDetailsCubit>()
                    .fetchOrderDetails(orderId),
              );
            }
            if (state is OrderDetailsLoaded) {
              return TechnicianOrderDetailsLoadedView(
                order: state.order,
                orderId: orderId,
                onRefresh: () => context
                    .read<OrderDetailsCubit>()
                    .fetchOrderDetails(orderId, showLoading: false),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  bool _shouldCloseAfterUpdate(TechnicianOrderStatus status) {
    return status == TechnicianOrderStatus.complete ||
        status == TechnicianOrderStatus.notComplete ||
        status == TechnicianOrderStatus.needSpareParts ||
        status == TechnicianOrderStatus.rejected;
  }
}
