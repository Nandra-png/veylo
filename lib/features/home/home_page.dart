import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/utils/relative_time.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/consent_row.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/info_note.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/surface_card.dart';
import '../../core/widgets/veylo_header.dart';
import '../../core/widgets/verdict_badge.dart';
import '../../data/models/scan_report.dart';
import 'home_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return AppScaffold(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VGap(AppSpacing.sm),
            VeyloHeader(onSettings: controller.openSettings),
            const VGap(AppSpacing.xl),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Periksa dulu,\nbaru klik.', style: AppTypography.h1),
                      const VGap(AppSpacing.sm),
                      Text(
                        'Tempel tautan yang bikin kamu ragu. Aku baca polanya sebelum kamu membuka.',
                        style: AppTypography.body,
                      ),
                    ],
                  ),
                ),
                const HGap(AppSpacing.sm),
                const MascotView(mood: MascotMood.wave, size: 104, animate: true),
              ],
            ),
            const VGap(AppSpacing.xl),
            SurfaceCard(
              shadow: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LINK CHECK',
                    style: AppTypography.caption.copyWith(
                      color: AppColors.orangeNormalHover,
                    ),
                  ),
                  const VGap(AppSpacing.xs),
                  Text('Ada tautan mencurigakan?', style: AppTypography.h3),
                  const VGap(AppSpacing.md),
                  Obx(
                    () => AppTextField(
                      controller: controller.input,
                      hint: 'contoh.com/verifikasi-akun',
                      keyboardType: TextInputType.url,
                      onChanged: controller.onChanged,
                      suffix: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.xs,
                          horizontal: AppSpacing.xs,
                        ),
                        child: Pressable(
                          onTap: controller.paste,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xs,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.orangeLight,
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                              border: Border.all(
                                color: AppColors.orangeLightActive,
                              ),
                            ),
                            child: Text(
                              'Tempel',
                              style: AppTypography.button.copyWith(
                                fontSize: 13,
                                color: AppColors.orangeNormalHover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const VGap(AppSpacing.md),
                  Obx(
                    () => ConsentRow(
                      value: controller.settings.consentGiven.value,
                      onChanged: controller.settings.setConsent,
                      text:
                          'Aku setuju tautan dibaca di perangkat ini. Tidak ada isi pesan yang dikirim ke server.',
                    ),
                  ),
                  const VGap(AppSpacing.md),
                  Obx(
                    () => PrimaryButton(
                      label: 'Periksa tautan',
                      icon: Icons.travel_explore_rounded,
                      onPressed: controller.canCheck.value ? controller.submit : null,
                    ),
                  ),
                  const VGap(AppSpacing.sm),
                  const InfoNote(
                    text:
                        'Veylo membaca bentuk tautan dan teks, belum membuka isi halaman.',
                  ),
                ],
              ),
            ),
            const VGap(AppSpacing.md),
            Obx(
              () => _ShieldStrip(
                active: controller.shield.watching.value,
                count: controller.shield.intercepted.length,
                onTap: controller.openShield,
              ),
            ),
            const VGap(AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: _QuickCard(
                    icon: Icons.center_focus_strong_rounded,
                    title: 'Lens',
                    subtitle: 'Pesan & tangkapan layar',
                    surface: AppColors.orangeLight,
                    onTap: controller.openLens,
                  ),
                ),
                const HGap(AppSpacing.sm),
                Expanded(
                  child: _QuickCard(
                    icon: Icons.health_and_safety_rounded,
                    title: 'Bantuan',
                    subtitle: 'Sudah terjadi sesuatu?',
                    surface: AppColors.dangerSurface,
                    onTap: controller.openResponse,
                  ),
                ),
              ],
            ),
            const VGap(AppSpacing.xl),
            SectionHeader(
              title: 'Terakhir diperiksa',
              trailing: Obx(
                () => controller.history.reports.isEmpty
                    ? const SizedBox.shrink()
                    : Pressable(
                        onTap: controller.openHistory,
                        child: Text(
                          'Lihat semua',
                          style: AppTypography.bodyStrong.copyWith(
                            fontSize: 13,
                            color: AppColors.orangeNormalHover,
                          ),
                        ),
                      ),
              ),
            ),
            const VGap(AppSpacing.sm),
            Obx(() {
              final reports = controller.history.recent;
              if (reports.isEmpty) {
                return const SurfaceCard(
                  color: AppColors.oatmeal,
                  borderColor: AppColors.oatmeal,
                  child: InfoNote(
                    icon: Icons.history_rounded,
                    text:
                        'Belum ada riwayat. Tautan yang kamu periksa akan muncul di sini.',
                  ),
                );
              }
              return Column(
                children: [
                  for (final report in reports)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: _RecentRow(
                        report: report,
                        onTap: () => controller.openReport(report),
                      ),
                    ),
                ],
              );
            }),
            const VGap(AppSpacing.lg),
            Center(
              child: Text(
                'Dibuat untuk dipakai sebelum panik.',
                style: AppTypography.meta.copyWith(color: AppColors.earth),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShieldStrip extends StatelessWidget {
  const _ShieldStrip({
    required this.active,
    required this.count,
    required this.onTap,
  });

  final bool active;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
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
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: active ? AppColors.safeSurface : AppColors.oatmeal,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Icon(
                active ? Icons.shield_rounded : Icons.shield_outlined,
                size: 20,
                color: active ? AppColors.safeInk : AppColors.earth,
              ),
            ),
            const HGap(AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    active ? 'Shield memantau clipboard' : 'Shield sedang diam',
                    style: AppTypography.h4.copyWith(fontSize: 14),
                  ),
                  const VGap(AppSpacing.micro),
                  Text(
                    count == 0
                        ? 'Tautan yang kamu salin akan diperiksa otomatis.'
                        : '$count tautan tertangkap sejauh ini.',
                    style: AppTypography.meta.copyWith(color: AppColors.charcoal),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: AppColors.earth,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.surface,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color surface;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      scale: 0.98,
      child: Container(
        height: 132,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: AppRadius.mdAll,
          border: Border.all(color: AppColors.clay.withValues(alpha: 0.6)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 22, color: AppColors.ink),
            const Spacer(),
            Text(title, style: AppTypography.h4),
            const VGap(AppSpacing.micro),
            Text(
              subtitle,
              style: AppTypography.meta.copyWith(color: AppColors.charcoal),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentRow extends StatelessWidget {
  const _RecentRow({required this.report, required this.onTap});

  final ScanReport report;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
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
                    style: AppTypography.bodyStrong.copyWith(fontSize: 14),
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
            VerdictBadge(level: report.level, compact: true),
          ],
        ),
      ),
    );
  }
}
