import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/something_went_wrong.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/home_app_bar.dart';
import 'package:asemaa_elkoon/features/manager_orders/domain/entities/manager_order_entity.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/manager_orders_cubit.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/manager_orders_state.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/screens/manager_order_details_screen.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/screens/manager_reports_screen.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/utils/manager_home_visible_orders.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/widgets/manager_home_recent_orders_section.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/widgets/manager_home_stats_row.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/widgets/manager_orders_skeleton.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_state.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManagerHomeScreen extends StatelessWidget {
  final VoidCallback? onProfileTap;
  final VoidCallback? onViewAllOrders;

  const ManagerHomeScreen({super.key, this.onProfileTap, this.onViewAllOrders});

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
                final homeOrders = visibleManagerHomeOrders(orders);

                return RefreshIndicator(
                  onRefresh: () =>
                      context.read<ManagerOrdersCubit>().fetchOrders(),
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
                        child: ManagerHomeStatsRow(orders: orders),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          SizeConfig.w(20),
                          SizeConfig.h(16),
                          SizeConfig.w(20),
                          0,
                        ),
                        child: _ReportsEntryCard(
                          onTap: () => Navigator.of(context)
                              .push(ManagerReportsScreen.route(orders)),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          SizeConfig.w(20),
                          SizeConfig.h(16),
                          SizeConfig.w(20),
                          0,
                        ),
                        child: ManagerHomeRecentOrdersSection(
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

class _ReportsEntryCard extends StatelessWidget {
  final VoidCallback onTap;
  const _ReportsEntryCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SizeConfig.w(14)),
      child: Container(
        padding: EdgeInsets.all(SizeConfig.w(16)),
        decoration: BoxDecoration(
          color: AppColors.babyblue,
          borderRadius: BorderRadius.circular(SizeConfig.w(14)),
        ),
        child: Row(
          children: [
            Icon(Icons.bar_chart_rounded,
                color: AppColors.primaryColor, size: SizeConfig.w(26)),
            SizedBox(width: SizeConfig.w(12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('التقارير',
                      style: CustomFont.cairoBold(
                          fontSize: SizeConfig.h(15),
                          color: AppColors.primaryColor)),
                  SizedBox(height: SizeConfig.h(2)),
                  Text('توزيع الحالات • أكثر المصاعد تكرارًا • القطع المستهلكة',
                      style: CustomFont.cairoRegular(
                          fontSize: SizeConfig.h(11),
                          color: AppColors.mutedTextColor),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            Icon(
              Directionality.of(context) == TextDirection.rtl
                  ? Icons.chevron_left_rounded
                  : Icons.chevron_right_rounded,
              color: AppColors.mutedTextColor,
              size: SizeConfig.w(22),
            ),
          ],
        ),
      ),
    );
  }
}
