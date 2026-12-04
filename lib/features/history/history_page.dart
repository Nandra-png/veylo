import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../core/design/design.dart';
import '../../core/utils/relative_time.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/info_note.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/surface_card.dart';
import '../../core/widgets/verdict_badge.dart';
import '../../data/models/scan_report.dart';
import '../../data/services/history_service.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final history = Get.find<HistoryService>();
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screen,
            AppSpacing.sm,
            AppSpacing.screen,
            0,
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
                  Text('Riwayat', style: AppTypography.h2),
                  const Spacer(),
                  Obx(
                    () => history.reports.isEmpty
                        ? const SizedBox.shrink()
                        : Pressable(
                            onTap: () => _confirmClear(history),
                            child: Text(
                              'Hapus semua',
                              style: AppTypography.meta.copyWith(
                                color: AppColors.dangerInk,
                              ),
                            ),
                          ),
                  ),
                ],
              ),
              const VGap(AppSpacing.md),
              Expanded(
                child: Obx(() {
                  final reports = history.reports;
                  if (reports.isEmpty) {
                    return const Center(
                      child: SurfaceCard(
                        color: AppColors.oatmeal,
                        borderColor: AppColors.oatmeal,
                        child: InfoNote(
                          icon: Icons.history_rounded,
                          text:
                              'Belum ada riwayat. Semua pemeriksaan disimpan di perangkat ini saja.',
                        ),
                      ),
                    );
                  }
                  return ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    itemCount: reports.length,
                    separatorBuilder: (_, _) => const VGap(AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final report = reports[index];
                      return Pressable(
                        onTap: () =>
                            Get.toNamed(Routes.result, arguments: report),
                        scale: 0.99,
                        child: Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: AppRadius.mdAll,
                            border: Border.all(color: AppColors.clay),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      report.kind == ScanKind.link
                                          ? hostOf(report.target)
                                          : report.displayTarget,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTypography.bodyStrong.copyWith(
                                        fontSize: 14,
                                      ),
                                    ),
                                    const VGap(AppSpacing.micro),
                                    Text(
                                      '${report.kind.label} - ${relativeTime(report.createdAt)}',
                                      style: AppTypography.meta,
                                    ),
                                  ],
                                ),
                              ),
                              const HGap(AppSpacing.sm),
                              VerdictBadge(
                                level: report.level,
                                compact: true,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
              const VGap(AppSpacing.md),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmClear(HistoryService history) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        backgroundColor: AppColors.cream,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
        title: Text('Hapus semua riwayat?', style: AppTypography.h3),
        content: Text(
          'Tautan yang pernah diperiksa akan hilang dari perangkat ini.',
          style: AppTypography.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text(
              'Batal',
              style: AppTypography.bodyStrong.copyWith(color: AppColors.charcoal),
            ),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text(
              'Hapus',
              style: AppTypography.bodyStrong.copyWith(color: AppColors.dangerInk),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) await history.clear();
  }
}
