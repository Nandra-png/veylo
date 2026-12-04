import 'package:flutter/material.dart';

import '../design/design.dart';
import 'gap.dart';

class InfoNote extends StatelessWidget {
  const InfoNote({
    super.key,
    required this.text,
    this.icon = Icons.info_outline_rounded,
    this.tone = AppColors.charcoal,
  });

  final String text;
  final IconData icon;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: tone),
        const HGap(AppSpacing.xs),
        Expanded(
          child: Text(
            text,
            style: AppTypography.meta.copyWith(color: tone, height: 1.5),
          ),
        ),
      ],
    );
  }
}
