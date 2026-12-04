import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../features/shell/shell_controller.dart';
import '../design/design.dart';
import 'pressable.dart';
import 'gap.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ShellController());
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screen,
          0,
          AppSpacing.screen,
          AppSpacing.sm,
        ),
        child: Container(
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
              _NavItem(
                label: 'Beranda',
                icon: Icons.home_rounded,
                active: controller.currentIndex == 0,
                onTap: () => controller.goTo(0),
              ),
              _NavItem(
                label: 'Lens',
                icon: Icons.center_focus_strong_rounded,
                active: controller.currentIndex == 1,
                onTap: () => controller.goTo(1),
              ),
              _NavItem(
                label: 'Bantuan',
                icon: Icons.health_and_safety_rounded,
                active: controller.currentIndex == 2,
                onTap: () => controller.goTo(2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  final String label;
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 20,
                color: active ? AppColors.cream : AppColors.earth,
              ),
              if (active) ...[
                const HGap(AppSpacing.xs),
                Text(
                  label,
                  style: AppTypography.button.copyWith(
                    color: AppColors.cream,
                    fontSize: 13,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class NavBarSpacer extends StatelessWidget {
  const NavBarSpacer({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox(height: AppSpacing.navHeight);
}
