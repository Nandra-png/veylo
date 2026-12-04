import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/step_tile.dart';
import '../../core/widgets/surface_card.dart';
import '../../data/content/response_guides.dart';

class GuidePage extends StatelessWidget {
  const GuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    final guide = Get.arguments as ResponseGuide;
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screen,
            AppSpacing.sm,
            AppSpacing.screen,
            AppSpacing.comfortable,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Pressable(
                onTap: Get.back,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(color: AppColors.clay),
                  ),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    size: 20,
                    color: AppColors.ink,
                  ),
                ),
              ),
              const VGap(AppSpacing.lg),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.micro,
                ),
                decoration: BoxDecoration(
                  color: AppColors.dangerSurface,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Text(
                  guide.urgent ? 'SEGERA' : 'PANDUAN',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.dangerInk,
                    fontSize: 10,
                  ),
                ),
              ),
              const VGap(AppSpacing.sm),
              Text(guide.title, style: AppTypography.h1),
              const VGap(AppSpacing.sm),
              Text(guide.intro, style: AppTypography.body),
              const VGap(AppSpacing.md),
              SurfaceCard(
                color: guide.urgent
                    ? AppColors.dangerSurface
                    : AppColors.warningSurface,
                borderColor: guide.urgent
                    ? AppColors.dangerSurface
                    : AppColors.warningSurface,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      guide.urgent
                          ? Icons.priority_high_rounded
                          : Icons.pause_circle_outline_rounded,
                      color: guide.urgent
                          ? AppColors.dangerInk
                          : AppColors.warningInk,
                    ),
                    const HGap(AppSpacing.sm),
                    Expanded(
                      child: Text(
                        guide.immediate,
                        style: AppTypography.bodyStrong.copyWith(
                          color: guide.urgent
                              ? AppColors.dangerInk
                              : AppColors.warningInk,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const VGap(AppSpacing.xl),
              SectionHeader(
                title: 'Siapkan ini',
                eyebrow: 'Sebelum menelepon atau melapor',
              ),
              const VGap(AppSpacing.sm),
              SurfaceCard(
                color: AppColors.oatmeal,
                borderColor: AppColors.oatmeal,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var index = 0; index < guide.prepare.length; index++)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: index == guide.prepare.length - 1
                              ? 0
                              : AppSpacing.xs,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.check_circle_outline_rounded,
                              size: 16,
                              color: AppColors.charcoal,
                            ),
                            const HGap(AppSpacing.xs),
                            Expanded(
                              child: Text(
                                guide.prepare[index],
                                style: AppTypography.meta.copyWith(
                                  color: AppColors.charcoal,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const VGap(AppSpacing.xl),
              SectionHeader(
                title: 'Urutan langkah',
                eyebrow: 'Ikuti dari atas',
              ),
              const VGap(AppSpacing.md),
              for (var index = 0; index < guide.steps.length; index++)
                StepTile(
                  index: index + 1,
                  title: guide.steps[index].title,
                  body: guide.steps[index].body,
                  last: index == guide.steps.length - 1,
                ),
              const VGap(AppSpacing.xl),
              SectionHeader(
                title: 'Jangan lakukan ini',
                eyebrow: 'Supaya tidak makin parah',
              ),
              const VGap(AppSpacing.sm),
              SurfaceCard(
                color: AppColors.dangerSurface,
                borderColor: AppColors.dangerSurface,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var index = 0; index < guide.avoid.length; index++)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: index == guide.avoid.length - 1
                              ? 0
                              : AppSpacing.xs,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.block_rounded,
                              size: 16,
                              color: AppColors.dangerInk,
                            ),
                            const HGap(AppSpacing.xs),
                            Expanded(
                              child: Text(
                                guide.avoid[index],
                                style: AppTypography.meta.copyWith(
                                  color: AppColors.dangerInk,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const VGap(AppSpacing.xl),
              SectionHeader(
                title: 'Lapor dan simpan bukti',
                eyebrow: 'Kanal resmi',
              ),
              const VGap(AppSpacing.sm),
              SurfaceCard(
                color: AppColors.infoSurface,
                borderColor: AppColors.infoSurface,
                child: Text(
                  guide.reporting,
                  style: AppTypography.body.copyWith(
                    color: AppColors.infoInk,
                    fontSize: 14,
                  ),
                ),
              ),
              const VGap(AppSpacing.md),
              SurfaceCard(
                color: AppColors.infoSurface,
                borderColor: AppColors.infoSurface,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bantuan langsung',
                      style: AppTypography.h4.copyWith(
                        color: AppColors.infoInk,
                      ),
                    ),
                    const VGap(AppSpacing.xs),
                    Text(
                      'Polisi 110. Otoritas Jasa Keuangan 157. Untuk bank, pakai nomor yang tertera di kartu atau aplikasi resmi.',
                      style: AppTypography.meta.copyWith(
                        color: AppColors.infoInk,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const VGap(AppSpacing.xl),
              PrimaryButton(label: 'Kembali ke Bantuan', onPressed: Get.back),
            ],
          ),
        ),
      ),
    );
  }
}
