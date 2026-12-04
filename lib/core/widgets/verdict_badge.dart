import 'package:flutter/material.dart';

import '../../data/models/verdict_level.dart';
import '../design/design.dart';
import '../presentation/verdict_style.dart';
import 'gap.dart';

class VerdictBadge extends StatelessWidget {
  const VerdictBadge({super.key, required this.level, this.compact = false});

  final VerdictLevel level;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final style = VerdictStyle.of(level);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? AppSpacing.xs : AppSpacing.sm,
        vertical: compact ? AppSpacing.micro : AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: style.surface,
        borderRadius: AppRadius.smAll,
        border: Border.all(color: style.ink.withValues(alpha: 0.16)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: style.ink, shape: BoxShape.circle),
          ),
          const HGap(AppSpacing.micro),
          Text(
            level.shortLabel.toUpperCase(),
            style: AppTypography.caption.copyWith(
              color: style.ink,
              fontSize: compact ? 10 : 11,
            ),
          ),
        ],
      ),
    );
  }
}
