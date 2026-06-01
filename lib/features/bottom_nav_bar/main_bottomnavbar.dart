import 'package:asemaa_elkoon/features/bottom_nav_bar/animated_bottom_navbar.dart';
import 'package:asemaa_elkoon/features/bottom_nav_bar/btm_nav_bar_entity.dart';
import 'package:asemaa_elkoon/features/home/presentation/screens/home_screen.dart';
import 'package:asemaa_elkoon/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:asemaa_elkoon/features/profile/presentation/screens/profile_screen.dart';
import 'package:asemaa_elkoon/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 3;
  late PageController _pageController;

  static const List<Widget> _pages = [
    ProfileScreen(),
    NotificationsScreen(),
    TasksScreen(),
    HomeScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNavTapped(int index) {
    setState(() => _selectedIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  List<BottomNavItem> _buildNavItems(AppLocalizations loc) {
    return [
      BottomNavItem(
        icon: Icons.person_outline_rounded,
        activeIcon: Icons.person_rounded,
        semanticLabel: loc.nav_profile,
      ),
      BottomNavItem(
        icon: Icons.notifications_none_rounded,
        activeIcon: Icons.notifications_rounded,
        semanticLabel: loc.nav_notifications,
      ),
      BottomNavItem(
        icon: Icons.assignment_outlined,
        activeIcon: Icons.assignment_rounded,
        semanticLabel: loc.nav_tasks,
      ),
      BottomNavItem(
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
        semanticLabel: loc.nav_home,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: _pages,
      ),
      bottomNavigationBar: AnimatedBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTapped,
        items: _buildNavItems(loc),
      ),
    );
  }
}
