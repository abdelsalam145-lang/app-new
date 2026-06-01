import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/something_went_wrong.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_orders_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_orders_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/screens/technician_order_details_screen.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_orders_filter.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_orders_loaded_view.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_orders_skeleton.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianOrderListScreen extends StatefulWidget {
  const TechnicianOrderListScreen({super.key});

  @override
  State<TechnicianOrderListScreen> createState() =>
      _TechnicianOrderListScreenState();
}

class _TechnicianOrderListScreenState extends State<TechnicianOrderListScreen> {
  TechnicianOrdersFilter _filter = TechnicianOrdersFilter.all;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              SizeConfig.w(20),
              SizeConfig.h(20),
              SizeConfig.w(20),
              SizeConfig.h(4),
            ),
            child: Text(
              loc.technician_orders_title,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(22),
                color: AppColors.onSurfaceColor,
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<TechnicianOrdersCubit, TechnicianOrdersState>(
              builder: (context, state) {
                if (state is TechnicianOrdersLoading) {
                  return const TechnicianOrdersSkeleton();
                }

                if (state is TechnicianOrdersError) {
                  return SomethingWentWrong(
                    message: state.message,
                    onRetry: () =>
                        context.read<TechnicianOrdersCubit>().fetchOrders(),
                  );
                }

                final orders = state is TechnicianOrdersLoaded
                    ? state.orders
                    : const <TechnicianOrderEntity>[];
                return TechnicianOrdersLoadedView(
                  orders: orders,
                  selectedFilter: _filter,
                  loc: loc,
                  onFilterChanged: (filter) => setState(() => _filter = filter),
                  onOrderTap: (order) => _openDetails(context, order),
                  onRefresh: () =>
                      context.read<TechnicianOrdersCubit>().fetchOrders(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openDetails(
    BuildContext context,
    TechnicianOrderEntity order,
  ) async {
    await Navigator.of(
      context,
    ).push<bool>(TechnicianOrderDetailsScreen.route(orderId: order.id));
    if (!context.mounted) return;
    context.read<TechnicianOrdersCubit>().fetchOrders();
  }
}
