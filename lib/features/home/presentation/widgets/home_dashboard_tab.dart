import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/something_went_wrong.dart';
import 'package:asemaa_elkoon/features/home/presentation/cubit/home_cubit.dart';
import 'package:asemaa_elkoon/features/home/presentation/cubit/home_state.dart';
import 'package:asemaa_elkoon/features/home/presentation/utils/home_service_request_navigator.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/banner_widgets/home_banner_card.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/home_app_bar.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/home_orders_section.dart';
import 'package:asemaa_elkoon/features/home/services/presentation/services_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeDashboardTab extends StatelessWidget {
  final VoidCallback? onProfileTap;
  final VoidCallback? onOrdersTap;

  const HomeDashboardTab({super.key, this.onProfileTap, this.onOrdersTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeError) {
          return SomethingWentWrong(
            message: state.message,
            onRetry: () => context.read<HomeCubit>().loadHomeData(),
          );
        }

        if (state is HomeLoading || state is HomeInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        final loaded = state is HomeLoaded ? state : null;
        if (loaded == null) return const SizedBox.shrink();

        final banners = loaded.homeData.ads.isNotEmpty
            ? loaded.homeData.ads
            : null;

        return RefreshIndicator(
          onRefresh: () => context.read<HomeCubit>().loadHomeData(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: SizeConfig.h(16)),
                  HomeAppBar(
                    profile: loaded.profile,
                    onProfileTap: onProfileTap,
                  ),
                  SizedBox(height: SizeConfig.h(20)),
                  if (banners != null && banners.isNotEmpty) ...[
                    HomeBannerSlider(
                      banners: banners,
                      onCtaTap: (selectedAd) {
                        debugPrint('User tapped on: ${selectedAd.name}');
                      },
                    ),
                    SizedBox(height: SizeConfig.h(20)),
                  ],
                  ServicesGrid(
                    categories: loaded.homeData.categories,
                    onCategoryTap: loaded.profile == null
                        ? null
                        : (category) => openHomeServiceRequestScreen(
                            context,
                            category: category,
                            user: loaded.profile!,
                          ),
                  ),
                  SizedBox(height: SizeConfig.h(24)),
                  HomeOrdersSection(
                    orders: loaded.recentVisibleOrders,
                    onViewAll: onOrdersTap,
                  ),
                  SizedBox(height: SizeConfig.h(24)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
