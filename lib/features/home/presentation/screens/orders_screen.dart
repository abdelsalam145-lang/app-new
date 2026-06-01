import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/home/presentation/cubit/home_cubit.dart';
import 'package:asemaa_elkoon/features/home/presentation/cubit/home_state.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/orders_screen_widgets/orders_empty_state.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/orders_screen_widgets/orders_segmented_filter.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/request_card.dart';
import 'package:asemaa_elkoon/features/order_details/presentation/screens/order_details_screen.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  OrdersFilter _filter = OrdersFilter.all;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeInitial || state is HomeLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is HomeError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        state.message,
                        style: CustomFont.cairoRegular(
                          fontSize: SizeConfig.h(14),
                          color: AppColors.mutedTextColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: SizeConfig.h(12)),
                      TextButton(
                        onPressed: () =>
                            context.read<HomeCubit>().loadHomeData(),
                        child: Text(loc.error_retry),
                      ),
                    ],
                  ),
                );
              }

              if (state is HomeLoaded) {
                final all = state.homeData.orders;
                final filtered =
                    all.where((order) => _filter.matches(order)).toList()
                      ..sort((a, b) {
                        if (a.createdAt == null && b.createdAt == null) {
                          return 0;
                        }
                        if (a.createdAt == null) {
                          return 1;
                        }
                        if (b.createdAt == null) {
                          return -1;
                        }
                        return b.createdAt!.compareTo(a.createdAt!);
                      });

                return Column(
                  children: [
                    SizedBox(height: SizeConfig.h(12)),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.w(20),
                      ),
                      child: OrdersSegmentedFilter(
                        selected: _filter,
                        loc: loc,
                        onSelect: (filter) => setState(() => _filter = filter),
                      ),
                    ),
                    SizedBox(height: SizeConfig.h(12)),
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () =>
                            context.read<HomeCubit>().loadHomeData(),
                        child: filtered.isEmpty
                            ? OrdersEmptyState(message: loc.no_orders_found)
                            : ListView.separated(
                                padding: EdgeInsets.symmetric(
                                  horizontal: SizeConfig.w(20),
                                  vertical: SizeConfig.h(4),
                                ),
                                itemCount: filtered.length,
                                separatorBuilder: (_, _) =>
                                    SizedBox(height: SizeConfig.h(12)),
                                itemBuilder: (_, i) => RequestCard(
                                  order: filtered[i],
                                  onTap: () {
                                    Navigator.of(context).push(
                                      OrderDetailsScreen.route(
                                        orderId: filtered[i].id,
                                      ),
                                    );
                                  },
                                ),
                              ),
                      ),
                    ),
                  ],
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
