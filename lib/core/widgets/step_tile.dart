import 'package:flutter/material.dart';

import '../design/design.dart';
import 'gap.dart';

class StepTile extends StatelessWidget {
  const StepTile({
    super.key,
    required this.index,
    required this.title,
    required this.body,
    this.last = false,
  });

  final int index;
  final String title;
  final String body;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.orangeLight,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.orangeLightActive),
                ),
                child: Text(
                  '$index',
                  style: AppTypography.button.copyWith(
                    color: AppColors.orangeNormalHover,
                    fontSize: 13,
                  ),
                ),
              ),
              if (!last)
                Expanded(
                  child: Container(width: 2, color: AppColors.clay),
                ),
            ],
          ),
          const HGap(AppSpacing.md),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: last ? 0 : AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const VGap(AppSpacing.micro),
                  Text(title, style: AppTypography.h4),
                  const VGap(AppSpacing.micro),
                  Text(body, style: AppTypography.body.copyWith(fontSize: 14)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
