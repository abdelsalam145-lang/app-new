import 'package:asemaa_elkoon/features/home/presentation/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class HomeShellScaffold extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final Widget body;

  const HomeShellScaffold({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: selectedIndex,
        onTap: onTabSelected,
      ),
      body: body,
    );
  }
}
