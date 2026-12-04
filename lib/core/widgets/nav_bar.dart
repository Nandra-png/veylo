import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../features/shell/shell_controller.dart';
import '../design/design.dart';
import 'pressable.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  static const height = 64.0;

  static const _items = [
    (icon: Icons.home_rounded, label: 'Beranda'),
    (icon: Icons.center_focus_strong_rounded, label: 'Lens'),
    (icon: Icons.health_and_safety_rounded, label: 'Bantuan'),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ShellController>();
    return MediaQuery.removeViewInsets(
      context: context,
      removeBottom: true,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screen,
            AppSpacing.xs,
            AppSpacing.screen,
            AppSpacing.sm,
          ),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Obx(() {
                final active = controller.index.value;
                return Container(
                  height: height,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.97),
                    borderRadius: AppRadius.pillAll,
                    border: Border.all(color: AppColors.clay),
                    boxShadow: AppElevation.floating,
                  ),
                  child: Row(
                    children: [
                      for (var i = 0; i < _items.length; i++)
                        _NavItem(
                          icon: _items[i].icon,
                          label: _items[i].label,
                          active: active == i,
                          onTap: () => controller.setIndex(i),
                        ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = active ? AppColors.cream : AppColors.earth;
    return Expanded(
      child: Semantics(
        button: true,
        selected: active,
        label: label,
        child: Pressable(
          onTap: onTap,
          child: Container(
            height: double.infinity,
            decoration: BoxDecoration(
              color: active ? AppColors.ink : AppColors.transparent,
              borderRadius: AppRadius.pillAll,
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 20, color: foreground),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: AppTypography.caption.copyWith(
                      fontSize: 10,
                      letterSpacing: 0.2,
                      color: foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
