import 'package:flutter/material.dart';

import '../design/design.dart';
import 'pressable.dart';
import 'gap.dart';

class VeyloHeader extends StatelessWidget {
  const VeyloHeader({super.key, this.onSettings});

  final VoidCallback? onSettings;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.orangeLight,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.orangeLightActive),
          ),
          padding: const EdgeInsets.all(AppSpacing.micro),
          child: Image.asset(
            'assets/mascot/veylo_logo.png',
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ),
        const HGap(AppSpacing.sm),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Veylo', style: AppTypography.h3),
            const VGap(AppSpacing.micro),
            Text(
              'PAUSE. UNDERSTAND. ACT.',
              style: AppTypography.caption.copyWith(
                fontSize: 9,
                letterSpacing: 1.1,
                color: AppColors.earth,
              ),
            ),
          ],
        ),
        const Spacer(),
        if (onSettings != null)
          Pressable(
            onTap: onSettings,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.oatmeal,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: AppColors.clay),
              ),
              child: const Icon(
                Icons.tune_rounded,
                size: 20,
                color: AppColors.charcoal,
              ),
            ),
          ),
      ],
    );
  }
}
