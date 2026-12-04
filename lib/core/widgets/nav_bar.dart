import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../features/shell/shell_controller.dart';
import '../design/design.dart';
import 'pressable.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  static const _items = [
    (icon: Icons.home_rounded, label: 'Beranda'),
    (icon: Icons.center_focus_strong_rounded, label: 'Lens'),
    (icon: Icons.health_and_safety_rounded, label: 'Bantuan'),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ShellController>();
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screen,
          0,
          AppSpacing.screen,
          AppSpacing.sm,
        ),
        child: Obx(() {
          final active = controller.index.value;
          return Container(
            height: AppSpacing.navHeight,
            padding: const EdgeInsets.all(AppSpacing.xs),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.96),
              borderRadius: AppRadius.pillAll,
              border: Border.all(color: AppColors.clay),
              boxShadow: AppElevation.floating,
            ),
            child: Row(
              children: [
                for (var i = 0; i < _items.length; i++)
                  _NavItem(
                    icon: _items[i].icon,
                    active: active == i,
                    onTap: () => controller.setIndex(i),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Pressable(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppMotion.base,
          curve: AppMotion.enter,
          height: double.infinity,
          decoration: BoxDecoration(
            color: active ? AppColors.ink : AppColors.transparent,
            borderRadius: AppRadius.pillAll,
          ),
          child: Icon(
            icon,
            size: 22,
            color: active ? AppColors.cream : AppColors.earth,
          ),
        ),
      ),
    );
  }
}
