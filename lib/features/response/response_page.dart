import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../core/design/design.dart';
import '../../core/widgets/action_tile.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/surface_card.dart';
import '../../core/widgets/veylo_header.dart';
import '../../data/content/response_guides.dart';

class ResponsePage extends StatelessWidget {
  const ResponsePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VGap(AppSpacing.sm),
            const VeyloHeader(),
            const VGap(AppSpacing.xl),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Sudah terjadi?\nMulai dari sini.', style: AppTypography.h1),
                      const VGap(AppSpacing.sm),
                      Text(
                        'Pilih yang paling mirip dengan situasimu. Urutannya disusun supaya tidak ada langkah penting yang terlewat.',
                        style: AppTypography.body,
                      ),
                    ],
                  ),
                ),
                const HGap(AppSpacing.xs),
                const MascotView(mood: MascotMood.danger, size: 96),
              ],
            ),
            const VGap(AppSpacing.lg),
            SurfaceCard(
              color: AppColors.infoSurface,
              borderColor: AppColors.infoSurface,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.phone_in_talk_rounded,
                    size: 18,
                    color: AppColors.infoInk,
                  ),
                  const HGap(AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Kalau uang baru saja berpindah, telepon bank lebih dulu. Gunakan nomor di kartu atau aplikasi resmi, bukan nomor dari chat.',
                      style: AppTypography.meta.copyWith(
                        color: AppColors.infoInk,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const VGap(AppSpacing.xl),
            const SectionHeader(
              title: 'Pilih situasi',
              eyebrow: 'Enam jalur bantuan',
            ),
            const VGap(AppSpacing.sm),
            for (final guide in responseGuides)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: ActionTile(
                  letter: guide.letter,
                  title: guide.title,
                  subtitle: guide.subtitle,
                  highlight: guide.urgent,
                  onTap: () => Get.toNamed(Routes.guide, arguments: guide),
                ),
              ),
            const VGap(AppSpacing.md),
            Center(
              child: Text(
                'Panduan ini bukan pengganti laporan resmi.',
                style: AppTypography.meta.copyWith(color: AppColors.earth),
              ),
            ),
            const VGap(AppSpacing.md),
          ],
        ),
      ),
    );
  }
}
