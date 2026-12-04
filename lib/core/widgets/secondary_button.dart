import 'package:flutter/material.dart';

import '../design/design.dart';
import 'pressable.dart';
import 'gap.dart';

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.expanded = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onPressed,
      child: Container(
        height: AppSpacing.control,
        width: expanded ? double.infinity : null,
        padding: expanded
            ? null
            : const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.orangeLight,
          borderRadius: AppRadius.pillAll,
          border: Border.all(color: AppColors.orangeLightActive),
        ),
        child: Row(
          mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20, color: AppColors.charcoal),
              const HGap(AppSpacing.xs),
            ],
            Text(
              label,
              style: AppTypography.button.copyWith(color: AppColors.ink),
            ),
          ],
        ),
      ),
    );
  }
}
