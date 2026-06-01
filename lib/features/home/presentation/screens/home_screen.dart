import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_cubit.dart';
import 'package:asemaa_elkoon/core/localization/presentation/cubit/language_state.dart';
import 'package:asemaa_elkoon/features/home/presentation/cubit/home_cubit.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/home_shell_body.dart';
import 'package:asemaa_elkoon/features/home/presentation/widgets/home_shell_scaffold.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_cubit.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/cubit/notification_state.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/utils/notification_order_refresh_policy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

const int _homeTabIndex = 0;
const int _ordersTabIndex = 1;
const int _profileTabIndex = 3;

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  int _selectedIndex = _homeTabIndex;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    context.read<HomeCubit>().loadHomeData();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  void _openTab(int tabIndex) {
    if (_selectedIndex == tabIndex) return;
    setState(() => _selectedIndex = tabIndex);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    context.read<HomeCubit>().loadHomeData();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<LanguageCubit, LanguageState>(
          listenWhen: (prev, curr) => prev != curr,
          listener: (context, _) => context.read<HomeCubit>().loadHomeData(),
        ),
        BlocListener<NotificationCubit, NotificationState>(
          listenWhen: shouldRefreshOrdersFromNotifications,
          listener: (context, _) => context.read<HomeCubit>().loadHomeData(),
        ),
      ],
      child: HomeShellScaffold(
        selectedIndex: _selectedIndex,
        onTabSelected: (index) => setState(() => _selectedIndex = index),
        body: HomeShellBody(
          selectedIndex: _selectedIndex,
          onProfileTap: () => _openTab(_profileTabIndex),
          onOrdersTap: () => _openTab(_ordersTabIndex),
        ),
      ),
    );
  }
}
