import 'package:flutter/material.dart';

import '../design/design.dart';
import 'pressable.dart';
import 'gap.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.loading = false,
    this.expanded = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !loading;
    return Pressable(
      onTap: enabled ? onPressed : null,
      child: AnimatedContainer(
        duration: AppMotion.fast,
        height: AppSpacing.control,
        width: expanded ? double.infinity : null,
        padding: expanded
            ? null
            : const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        decoration: BoxDecoration(
          color: enabled ? AppColors.orangeNormal : AppColors.clay,
          borderRadius: AppRadius.pillAll,
          boxShadow: enabled ? AppElevation.floating : AppElevation.none,
        ),
        child: Row(
          mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (loading)
              const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.cream,
                ),
              )
            else if (icon != null)
              Icon(
                icon,
                size: 20,
                color: enabled ? AppColors.cream : AppColors.earth,
              ),
            if (loading || icon != null) const HGap(AppSpacing.xs),
            Text(
              label,
              style: AppTypography.button.copyWith(
                color: enabled ? AppColors.cream : AppColors.earth,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
