import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/presentation/verdict_style.dart';
import '../../core/utils/relative_time.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/secondary_button.dart';
import '../../core/widgets/surface_card.dart';
import '../../data/models/evidence.dart';
import '../../data/models/verdict_level.dart';
import '../../data/models/scan_report.dart';
import 'result_controller.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  late final ResultController controller;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<ResultController>()) {
      Get.delete<ResultController>(force: true);
    }
    controller = Get.put(ResultController(Get.arguments as ScanReport));
  }

  @override
  void dispose() {
    if (Get.isRegistered<ResultController>() &&
        identical(Get.find<ResultController>(), controller)) {
      Get.delete<ResultController>(force: true);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final report = controller.report;
    final style = VerdictStyle.of(report.level);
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
              Row(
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
                  const HGap(AppSpacing.sm),
                  Text('Hasil pemeriksaan', style: AppTypography.h4),
                  const Spacer(),
                  Text(
                    relativeTime(report.createdAt),
                    style: AppTypography.meta,
                  ),
                ],
              ),
              const VGap(AppSpacing.lg),
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: style.surface,
                  borderRadius: AppRadius.lgAll,
                  border: Border.all(color: style.ink.withValues(alpha: 0.12)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(style.icon, size: 18, color: style.ink),
                                  const HGap(AppSpacing.xs),
                                  Text(
                                    report.level.label.toUpperCase(),
                                    style: AppTypography.caption.copyWith(
                                      color: style.ink,
                                    ),
                                  ),
                                ],
                              ),
                              const VGap(AppSpacing.sm),
                              Text(style.headline, style: AppTypography.h2),
                              const VGap(AppSpacing.xs),
                              Text(
                                controller.targetLabel,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.bodyStrong.copyWith(
                                  color: style.ink,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const HGap(AppSpacing.xs),
                        MascotView(mood: style.mood, size: 112),
                      ],
                    ),
                    const VGap(AppSpacing.md),
                    _ScoreMeter(score: report.score, color: style.ink),
                  ],
                ),
              ),
              const VGap(AppSpacing.xl),
              Text('Yang aku temukan', style: AppTypography.h3),
              const VGap(AppSpacing.sm),
              for (final evidence in report.evidences)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: _EvidenceRow(evidence: evidence),
                ),
              const VGap(AppSpacing.md),
              SurfaceCard(
                color: AppColors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.shield_moon_rounded,
                          size: 18,
                          color: AppColors.orangeNormalHover,
                        ),
                        const HGap(AppSpacing.xs),
                        Text(
                          'LANGKAH AMAN BERIKUTNYA',
                          style: AppTypography.caption.copyWith(
                            color: AppColors.orangeNormalHover,
                          ),
                        ),
                      ],
                    ),
                    const VGap(AppSpacing.sm),
                    Text(style.nextStep, style: AppTypography.body),
                  ],
                ),
              ),
              const VGap(AppSpacing.lg),
              PrimaryButton(
                label: controller.isLink
                    ? 'Buka di browser'
                    : 'Lihat langkah aman',
                icon: controller.isLink
                    ? Icons.open_in_browser_rounded
                    : Icons.arrow_forward_rounded,
                onPressed: controller.isLink
                    ? controller.openTarget
                    : controller.openGuide,
              ),
              const VGap(AppSpacing.sm),
              if (controller.isLink)
                SecondaryButton(
                  label: 'Lihat langkah aman',
                  icon: Icons.health_and_safety_outlined,
                  onPressed: controller.openGuide,
                ),
              if (controller.isLink) const VGap(AppSpacing.sm),
              SecondaryButton(
                label: 'Salin tautan',
                icon: Icons.copy_rounded,
                onPressed: controller.copyTarget,
              ),
              const VGap(AppSpacing.sm),
              Center(
                child: Pressable(
                  onTap: controller.removeFromHistory,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Text(
                      'Hapus dari riwayat',
                      style: AppTypography.meta.copyWith(
                        color: AppColors.earth,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
              ),
              const VGap(AppSpacing.md),
              Text(
                'Veylo menilai bentuk tautan, bukan isi halaman. Tetap periksa lewat kanal resmi kalau ragu.',
                style: AppTypography.meta.copyWith(height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScoreMeter extends StatelessWidget {
  const _ScoreMeter({required this.score, required this.color});

  final int score;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final filled = (score / 10).ceil().clamp(0, 10);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(10, (index) {
            final active = index < filled;
            return Expanded(
              child: Container(
                height: 5,
                margin: EdgeInsets.only(
                  right: index == 9 ? 0 : AppSpacing.micro,
                ),
                decoration: BoxDecoration(
                  color: active ? color : color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            );
          }),
        ),
        const VGap(AppSpacing.xs),
        Text(
          'Skor indikasi $score dari 100',
          style: AppTypography.meta.copyWith(color: color),
        ),
      ],
    );
  }
}

class _EvidenceRow extends StatelessWidget {
  const _EvidenceRow({required this.evidence});

  final Evidence evidence;

  @override
  Widget build(BuildContext context) {
    final (icon, tone) = switch (evidence.severity) {
      EvidenceSeverity.note => (Icons.info_outline_rounded, AppColors.charcoal),
      EvidenceSeverity.watch => (
        Icons.visibility_outlined,
        AppColors.warningInk,
      ),
      EvidenceSeverity.risk => (
        Icons.warning_amber_rounded,
        AppColors.dangerInk,
      ),
    };

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: AppColors.clay),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: tone.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(icon, size: 18, color: tone),
          ),
          const HGap(AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  evidence.title,
                  style: AppTypography.h4.copyWith(fontSize: 14),
                ),
                const VGap(AppSpacing.micro),
                Text(
                  evidence.detail,
                  style: AppTypography.meta.copyWith(
                    color: AppColors.charcoal,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
