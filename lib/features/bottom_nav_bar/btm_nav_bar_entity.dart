import 'package:flutter/material.dart';

class BottomNavItem {
  final IconData icon;
  final IconData activeIcon;
  final String semanticLabel;
  final bool hasBadge;
  final int badgeCount;

  const BottomNavItem({
    required this.icon,
    required this.activeIcon,
    required this.semanticLabel,
    this.hasBadge = false,
    this.badgeCount = 0,
  });
}
