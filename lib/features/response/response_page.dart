import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../core/design/design.dart';
import '../../core/widgets/action_tile.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/veylo_header.dart';
import '../../data/content/response_guides.dart';

class ResponsePage extends StatelessWidget {
  const ResponsePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screen,
        AppSpacing.sm,
        AppSpacing.screen,
        AppSpacing.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VeyloHeader(),
          const VGap(AppSpacing.comfortable),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text('Sudah terjadi?', style: AppTypography.h1),
              ),
              const MascotView(mood: MascotMood.danger, size: 76),
            ],
          ),
          const VGap(AppSpacing.xs),
          Text(
            'Pilih yang paling mirip. Urutannya sudah disusun.',
            style: AppTypography.body.copyWith(color: AppColors.charcoal),
          ),
          const VGap(AppSpacing.lg),
          for (final guide in responseGuides)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: ActionTile(
                letter: guide.letter,
                title: guide.title,
                subtitle: guide.subtitle,
                highlight: guide.urgent,
                onTap: () => Get.toNamed(Routes.guide, arguments: guide),
              ),
            ),
          const VGap(AppSpacing.md),
          Text(
            'Bukan pengganti laporan resmi.',
            style: AppTypography.meta,
          ),
        ],
      ),
    );
  }
}
