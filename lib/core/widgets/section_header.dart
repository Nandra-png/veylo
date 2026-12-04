import 'package:flutter/material.dart';

import '../design/design.dart';
import 'gap.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: Text(title, style: AppTypography.h2)),
            ?trailing,
          ],
        ),
        if (eyebrow != null) ...[
          const VGap(AppSpacing.micro),
          Text(
            eyebrow!.toUpperCase(),
            style: AppTypography.caption.copyWith(color: AppColors.earth),
          ),
        ],
        if (subtitle != null) ...[
          const VGap(AppSpacing.xs),
          Text(subtitle!, style: AppTypography.body),
        ],
      ],
    );
  }
}
