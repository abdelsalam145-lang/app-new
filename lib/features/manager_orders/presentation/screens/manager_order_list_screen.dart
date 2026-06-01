import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/something_went_wrong.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/manager_orders_cubit.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/manager_orders_state.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/screens/manager_order_details_screen.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/utils/manager_orders_filter.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/widgets/manager_orders_loaded_view.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/widgets/manager_orders_skeleton.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManagerOrderListScreen extends StatefulWidget {
  const ManagerOrderListScreen({super.key});

  @override
  State<ManagerOrderListScreen> createState() => _ManagerOrderListScreenState();
}

class _ManagerOrderListScreenState extends State<ManagerOrderListScreen> {
  ManagerOrdersFilter _filter = ManagerOrdersFilter.all;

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
              loc.manager_orders_title,
              style: CustomFont.cairoBold(
                fontSize: SizeConfig.h(22),
                color: AppColors.onSurfaceColor,
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<ManagerOrdersCubit, ManagerOrdersState>(
              builder: (context, state) {
                if (state is ManagerOrdersLoading) {
                  return const ManagerOrdersSkeleton();
                }

                if (state is ManagerOrdersError) {
                  return SomethingWentWrong(
                    message: state.message,
                    onRetry: () =>
                        context.read<ManagerOrdersCubit>().fetchOrders(),
                  );
                }

                final orders = state is ManagerOrdersLoaded
                    ? state.orders
                    : const <ManagerOrderEntity>[];
                return ManagerOrdersLoadedView(
                  orders: orders,
                  selectedFilter: _filter,
                  loc: loc,
                  onFilterChanged: (filter) => setState(() => _filter = filter),
                  onOrderTap: (order) => _openDetails(context, order),
                  onRefresh: () =>
                      context.read<ManagerOrdersCubit>().fetchOrders(),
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
    ManagerOrderEntity order,
  ) async {
    final city = context.read<ProfileCubit>().state.user?.city.apiValue ?? '';
    final didAssign = await Navigator.of(context).push<bool>(
      ManagerOrderDetailsScreen.route(orderId: order.id, managerCity: city),
    );
    if (didAssign != true || !context.mounted) return;

    final loc = AppLocalizations.of(context)!;
    AppSnackBar.success(context, loc.order_details_step_assigned);
    await context.read<ManagerOrdersCubit>().fetchOrders();
  }
}
