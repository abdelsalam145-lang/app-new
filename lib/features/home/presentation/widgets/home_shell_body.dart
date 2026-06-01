import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/features/home/presentation/screens/orders_screen.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/home_dashboard_tab.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeShellBody extends StatelessWidget {
  final int selectedIndex;
  final VoidCallback onProfileTap;
  final VoidCallback onOrdersTap;

  const HomeShellBody({
    super.key,
    required this.selectedIndex,
    required this.onProfileTap,
    required this.onOrdersTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: IndexedStack(
        index: selectedIndex,
        children: [
          HomeDashboardTab(
            onProfileTap: onProfileTap,
            onOrdersTap: onOrdersTap,
          ),
          const OrdersScreen(),
          const NotificationsScreen(),
          BlocProvider(
            create: (_) => di.sl<ProfileCubit>(),
            child: const ProfileScreen(),
          ),
        ],
      ),
    );
  }
}
