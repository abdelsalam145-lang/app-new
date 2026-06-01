import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ── Data model ────────────────────────────────────────────────────────────────

class AppBottomNavItem {
  final String activePath;
  final String inactivePath;
  final String Function(AppLocalizations) label;

  const AppBottomNavItem({
    required this.activePath,
    required this.inactivePath,
    required this.label,
  });
}

const _defaultNavItems = <AppBottomNavItem>[
  AppBottomNavItem(
    activePath: Images.homeActive,
    inactivePath: Images.homeInactive,
    label: _labelHome,
  ),
  AppBottomNavItem(
    activePath: Images.ordersActive,
    inactivePath: Images.ordersInactive,
    label: _labelTasks,
  ),
  AppBottomNavItem(
    activePath: Images.notificationsActive,
    inactivePath: Images.notificationsInactive,
    label: _labelNotifications,
  ),
  AppBottomNavItem(
    activePath: Images.profileActive,
    inactivePath: Images.profileInactive,
    label: _labelProfile,
  ),
];

String _labelHome(AppLocalizations l) => l.nav_home;
String _labelTasks(AppLocalizations l) => l.nav_tasks;
String _labelNotifications(AppLocalizations l) => l.nav_notifications;
String _labelProfile(AppLocalizations l) => l.nav_profile;

// ── Public widget ─────────────────────────────────────────────────────────────

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Map<int, int> badges;
  final List<AppBottomNavItem> items;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.badges = const {},
    this.items = _defaultNavItems,
  });

  @override
  Widget build(BuildContext context) {
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    if (keyboardOpen) return const SizedBox.shrink();

    final loc = AppLocalizations.of(context)!;

    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(35)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,

            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(items.length, (i) {
              return _NavBarItem(
                item: items[i],
                label: items[i].label(loc),
                isSelected: currentIndex == i,
                badge: badges[i],
                onTap: () => onTap(i),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ── Private widgets ───────────────────────────────────────────────────────────

class _NavBarItem extends StatelessWidget {
  final AppBottomNavItem item;
  final String label;
  final bool isSelected;
  final int? badge;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.item,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = MediaQuery.sizeOf(context).width * 0.062;

    return Expanded(
      child: Semantics(
        label: label,
        button: true,
        selected: isSelected,
        child: InkWell(
          onTap: onTap,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _IconWithBadge(
                iconPath: isSelected ? item.activePath : item.inactivePath,
                iconSize: iconSize,
                badge: badge,
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                child: isSelected
                    ? Padding(
                        padding: EdgeInsets.only(top: SizeConfig.h(4)),
                        child: Text(
                          label,
                          style: CustomFont.cairoBold(
                            fontSize: SizeConfig.h(11),
                            color: AppColors.primaryColor,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconWithBadge extends StatelessWidget {
  final String iconPath;
  final double iconSize;
  final int? badge;

  const _IconWithBadge({
    required this.iconPath,
    required this.iconSize,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final hasBadge = badge != null && badge! > 0;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        SvgPicture.asset(iconPath, width: iconSize, height: iconSize),
        if (hasBadge)
          Positioned(top: -4, right: -4, child: _Badge(count: badge!)),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final int count;

  const _Badge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        count > 99 ? '99+' : '$count',
        style: CustomFont.cairoBold(color: Colors.white, fontSize: 9),
      ),
    );
  }
}
