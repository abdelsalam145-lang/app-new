import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/something_went_wrong.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/home_app_bar.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_state.dart';
import 'package:asemaa_elkoon/features/worker_app/domain/entities/technician_order_entity.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_orders_cubit.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/cubit/technician_orders_state.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/screens/technician_order_details_screen.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/utils/technician_home_visible_orders.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_home_recent_orders_section.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_home_stats_row.dart';
import 'package:asemaa_elkoon/features/worker_app/features/presentation/widgets/technician_orders_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TechnicianHomeScreen extends StatelessWidget {
  final VoidCallback? onProfileTap;
  final VoidCallback? onViewAllOrders;

  const TechnicianHomeScreen({
    super.key,
    this.onProfileTap,
    this.onViewAllOrders,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              SizeConfig.w(20),
              SizeConfig.h(16),
              SizeConfig.w(20),
              SizeConfig.h(8),
            ),
            child: BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) =>
                  HomeAppBar(profile: state.user, onProfileTap: onProfileTap),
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
                final homeOrders = visibleTechnicianHomeOrders(orders);

                return RefreshIndicator(
                  onRefresh: () =>
                      context.read<TechnicianOrdersCubit>().fetchOrders(),
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.only(bottom: SizeConfig.h(20)),
                    children: [
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          SizeConfig.w(20),
                          SizeConfig.h(16),
                          SizeConfig.w(20),
                          SizeConfig.h(4),
                        ),
                        child: TechnicianHomeStatsRow(orders: orders),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          SizeConfig.w(20),
                          SizeConfig.h(16),
                          SizeConfig.w(20),
                          0,
                        ),
                        child: TechnicianHomeRecentOrdersSection(
                          orders: homeOrders,
                          onViewAll: onViewAllOrders,
                          onOrderTap: (order) => _openDetails(context, order),
                        ),
                      ),
                    ],
                  ),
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
