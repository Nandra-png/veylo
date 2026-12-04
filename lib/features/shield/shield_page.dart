import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/utils/relative_time.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/info_note.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/surface_card.dart';
import '../../core/widgets/verdict_badge.dart';
import '../../data/models/shield_event.dart';
import '../../data/services/shield_service.dart';

class ShieldPage extends StatelessWidget {
  const ShieldPage({super.key});

  @override
  Widget build(BuildContext context) {
    final shield = Get.find<ShieldService>();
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
              Text('Shield', style: AppTypography.h1),
              const VGap(AppSpacing.xs),
              Text(
                'Veylo memeriksa tautan yang kamu salin, tanpa perlu menempelnya sendiri.',
                style: AppTypography.body,
              ),
              const VGap(AppSpacing.lg),
              SurfaceCard(
                child: Column(
                  children: [
                    Obx(
                      () => Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: shield.watching.value
                                  ? AppColors.safeSurface
                                  : AppColors.oatmeal,
                              borderRadius: BorderRadius.circular(AppRadius.md),
                            ),
                            child: Icon(
                              shield.watching.value
                                  ? Icons.shield_rounded
                                  : Icons.shield_outlined,
                              size: 22,
                              color: shield.watching.value
                                  ? AppColors.safeInk
                                  : AppColors.earth,
                            ),
                          ),
                          const HGap(AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Pantau clipboard', style: AppTypography.h4),
                                const VGap(AppSpacing.micro),
                                Text(
                                  shield.watching.value
                                      ? 'Aktif saat Veylo terbuka'
                                      : 'Sedang dimatikan',
                                  style: AppTypography.meta,
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: shield.watching.value,
                            activeThumbColor: AppColors.cream,
                            activeTrackColor: AppColors.orangeNormal,
                            inactiveThumbColor: AppColors.white,
                            inactiveTrackColor: AppColors.clay,
                            onChanged: shield.toggle,
                          ),
                        ],
                      ),
                    ),
                    const VGap(AppSpacing.md),
                    const Divider(),
                    const VGap(AppSpacing.md),
                    InfoNote(
                      icon: Icons.info_outline_rounded,
                      text:
                          'Android tidak mengizinkan aplikasi biasa membaca clipboard di latar belakang. Pemantauan berjalan selama Veylo ada di layar atau baru dibuka.',
                    ),
                  ],
                ),
              ),
              const VGap(AppSpacing.md),
              PrimaryButton(
                label: 'Periksa clipboard sekarang',
                icon: Icons.content_paste_search_rounded,
                onPressed: shield.scanClipboardNow,
              ),
              const VGap(AppSpacing.xl),
              SectionHeader(
                title: 'Tertangkap',
                eyebrow: 'Tautan yang lewat',
                trailing: Obx(
                  () => shield.intercepted.isEmpty
                      ? const SizedBox.shrink()
                      : Pressable(
                          onTap: shield.intercepted.clear,
                          child: Text(
                            'Bersihkan',
                            style: AppTypography.meta.copyWith(
                              color: AppColors.earth,
                            ),
                          ),
                        ),
                ),
              ),
              const VGap(AppSpacing.sm),
              Obx(() {
                final events = shield.intercepted;
                if (events.isEmpty) {
                  return const SurfaceCard(
                    color: AppColors.oatmeal,
                    borderColor: AppColors.oatmeal,
                    child: InfoNote(
                      icon: Icons.content_copy_rounded,
                      text:
                          'Salin tautan dari aplikasi chat, lalu kembali ke Veylo. Tautan yang berisiko akan langsung ditahan.',
                    ),
                  );
                }
                return Column(
                  children: [
                    for (final event in events)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: _EventRow(event: event),
                      ),
                  ],
                );
              }),
              const VGap(AppSpacing.md),
              Text(
                'Shield bukan pemblokir sistem. Veylo tidak bisa menghentikan aplikasi lain membuka tautan tanpa izin khusus Android.',
                style: AppTypography.meta.copyWith(height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EventRow extends StatelessWidget {
  const _EventRow({required this.event});

  final ShieldEvent event;

  @override
  Widget build(BuildContext context) {
    return Container(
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
                  hostOf(event.link),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyStrong.copyWith(fontSize: 14),
                ),
                const VGap(AppSpacing.micro),
                Text(
                  relativeTime(event.capturedAt),
                  style: AppTypography.meta,
                ),
              ],
            ),
          ),
          const HGap(AppSpacing.sm),
          VerdictBadge(level: event.level, compact: true),
        ],
      ),
    );
  }
}
