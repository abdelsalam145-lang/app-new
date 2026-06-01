import 'package:asemaa_elkoon/features/bottom_nav_bar/btm_nav_bar_entity.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:flutter/material.dart';

class AnimatedBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<BottomNavItem> items;

  const AnimatedBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    if (isKeyboardOpen) return const SizedBox.shrink();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: SizeConfig.w(10),
            offset: Offset(0, -SizeConfig.h(5)),
          ),
        ],
      ),
      child: SafeArea(
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: Theme.of(context).primaryColor,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isActive = index == currentIndex;

            return BottomNavigationBarItem(
              icon: _buildIcon(context, item, isActive: isActive),
              label: item.semanticLabel,
              tooltip: item.semanticLabel,
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildIcon(
    BuildContext context,
    BottomNavItem item, {
    required bool isActive,
  }) {
    final baseIconSize = SizeConfig.w(22.5);

    Widget iconWidget = AnimatedScale(
      scale: isActive ? 1.15 : 1.0,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutBack,
      child: Icon(isActive ? item.activeIcon : item.icon, size: baseIconSize),
    );

    if (item.badgeCount > 0) {
      iconWidget = Badge(
        isLabelVisible: true,
        label: Text('${item.badgeCount}'),
        offset: Offset(SizeConfig.w(5), -SizeConfig.h(5)),
        child: iconWidget,
      );
    }

    return Semantics(
      label: item.semanticLabel,
      selected: isActive,
      child: iconWidget,
    );
  }
}
