import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_cubit.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_state.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/bottom_nav_bar.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/cubit/manager_orders_cubit.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/screens/manager_home_screen.dart';
import 'package:asemaa_elkoon/features/manager_orders/presentation/screens/manager_order_list_screen.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_cubit.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_state.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_order_refresh_policy.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManagerShell extends StatefulWidget {
  const ManagerShell({super.key});

  @override
  State<ManagerShell> createState() => _ManagerShellState();
}

class _ManagerShellState extends State<ManagerShell>
    with WidgetsBindingObserver {
  static final _navItems = <AppBottomNavItem>[
    AppBottomNavItem(
      activePath: Images.homeActive,
      inactivePath: Images.homeInactive,
      label: (loc) => loc.nav_home,
    ),
    AppBottomNavItem(
      activePath: Images.ordersActive,
      inactivePath: Images.ordersInactive,
      label: (loc) => loc.nav_tasks,
    ),
    AppBottomNavItem(
      activePath: Images.notificationsActive,
      inactivePath: Images.notificationsInactive,
      label: (loc) => loc.nav_notifications,
    ),
    AppBottomNavItem(
      activePath: Images.profileActive,
      inactivePath: Images.profileInactive,
      label: (loc) => loc.nav_profile,
    ),
  ];

  int _selectedIndex = 0;
  final Set<int> _visitedTabs = {0};
  late final ManagerOrdersCubit _managerOrdersCubit;
  late final ProfileCubit _profileCubit;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _managerOrdersCubit = di.sl<ManagerOrdersCubit>()..fetchOrders();
    _profileCubit = di.sl<ProfileCubit>()..loadProfile();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _managerOrdersCubit.close();
    _profileCubit.close();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    _managerOrdersCubit.fetchOrders();
  }

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
      _visitedTabs.add(index);
    });
  }

  Widget _buildTab(int index) {
    switch (index) {
      case 0:
        return ManagerHomeScreen(
          onViewAllOrders: () => _selectTab(1),
          onProfileTap: () => _selectTab(3),
        );
      case 1:
        return const ManagerOrderListScreen();
      case 2:
        return const NotificationsScreen();
      case 3:
        return const ProfileScreen();
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<LanguageCubit, LanguageState>(
          listenWhen: (prev, curr) => prev.locale != curr.locale,
          listener: (_, _) => _managerOrdersCubit.fetchOrders(),
        ),
        BlocListener<NotificationCubit, NotificationState>(
          listenWhen: shouldRefreshOrdersFromNotifications,
          listener: (_, _) => _managerOrdersCubit.fetchOrders(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: _managerOrdersCubit),
          BlocProvider.value(value: _profileCubit),
        ],
        child: Scaffold(
          backgroundColor: Colors.white,
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: _selectedIndex,
            onTap: _selectTab,
            items: _navItems,
          ),
          body: SafeArea(
            child: IndexedStack(
              index: _selectedIndex,
              children: List.generate(
                _navItems.length,
                (index) => _visitedTabs.contains(index)
                    ? _buildTab(index)
                    : const SizedBox.shrink(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
