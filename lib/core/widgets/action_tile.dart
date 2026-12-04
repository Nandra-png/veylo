import 'package:flutter/material.dart';

import '../design/design.dart';
import 'pressable.dart';
import 'gap.dart';

class ActionTile extends StatelessWidget {
  const ActionTile({
    super.key,
    required this.letter,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.highlight = false,
  });

  final String letter;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      scale: 0.985,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: highlight ? AppColors.dangerSurface : AppColors.white,
          borderRadius: AppRadius.mdAll,
          border: Border.all(
            color: highlight
                ? AppColors.dangerInk.withValues(alpha: 0.18)
                : AppColors.clay,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: highlight ? AppColors.white : AppColors.oatmeal,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Text(
                letter,
                style: AppTypography.h4.copyWith(
                  color: highlight ? AppColors.dangerInk : AppColors.ink,
                ),
              ),
            ),
            const HGap(AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.h4),
                  const VGap(AppSpacing.micro),
                  Text(
                    subtitle,
                    style: AppTypography.meta.copyWith(
                      color: AppColors.charcoal,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const HGap(AppSpacing.xs),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: AppColors.earth,
            ),
          ],
        ),
      ),
    );
  }
}
