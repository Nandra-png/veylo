import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/utils/relative_time.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/primary_button.dart';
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
          VeyloHeader(onSettings: controller.openSettings),
          const VGap(AppSpacing.comfortable),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  'Periksa dulu,\nbaru klik.',
                  style: AppTypography.h1,
                ),
              ),
              const MascotView(mood: MascotMood.wave, size: 88, animate: true),
            ],
          ),
          const VGap(AppSpacing.comfortable),
          SurfaceCard(
            shadow: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextField(
                  controller: controller.input,
                  hint: 'Tempel tautan',
                  keyboardType: TextInputType.url,
                  onChanged: controller.onChanged,
                  suffix: Pressable(
                    onTap: controller.paste,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.orangeLight,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      child: Text(
                        'Tempel',
                        style: AppTypography.caption.copyWith(
                          color: AppColors.orangeNormalHover,
                        ),
                      ),
                    ),
                  ),
                ),
                const VGap(AppSpacing.md),
                Obx(
                  () => PrimaryButton(
                    label: 'Periksa',
                    onPressed: controller.canCheck.value
                        ? controller.submit
                        : null,
                  ),
                ),
              ],
            ),
          ),
          const VGap(AppSpacing.md),
          Obx(
            () => _ProtectionLine(
              active: controller.settings.linkProtection.value,
              onTap: controller.openSettings,
              onChanged: controller.setLinkProtection,
            ),
          ),
          const VGap(AppSpacing.sm),
          Obx(
            () => _ConsentLine(
              value: controller.settings.consentGiven.value,
              onChanged: controller.settings.setConsent,
            ),
          ),
          const VGap(AppSpacing.lg),
          Obx(
            () => _ShieldLine(
              active: controller.shield.watching.value,
              count: controller.shield.intercepted.length,
              onTap: controller.openShield,
            ),
          ),
          const VGap(AppSpacing.comfortable),
          Obx(() {
            final reports = controller.history.recent;
            if (reports.isEmpty) {
              return Text('Belum ada riwayat.', style: AppTypography.meta);
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Terakhir', style: AppTypography.h4),
                    const Spacer(),
                    Pressable(
                      onTap: controller.openHistory,
                      child: Text(
                        'Semua',
                        style: AppTypography.meta.copyWith(
                          color: AppColors.orangeNormalHover,
                        ),
                      ),
                    ),
                  ],
                ),
                const VGap(AppSpacing.sm),
                for (final report in reports)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                    child: _RecentRow(
                      report: report,
                      onTap: () => controller.openReport(report),
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _ProtectionLine extends StatelessWidget {
  const _ProtectionLine({
    required this.active,
    required this.onTap,
    required this.onChanged,
  });

  final bool active;
  final VoidCallback onTap;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: AppSpacing.md, right: AppSpacing.xs),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.7),
        borderRadius: AppRadius.pillAll,
        border: Border.all(color: AppColors.clay),
      ),
      child: Row(
        children: [
          Icon(
            active ? Icons.link_rounded : Icons.link_off_rounded,
            size: 18,
            color: active ? AppColors.safeInk : AppColors.earth,
          ),
          const HGap(AppSpacing.sm),
          Expanded(
            child: Pressable(
              onTap: onTap,
              scale: 0.99,
              child: Text(
                'Cek tautan',
                style: AppTypography.bodyStrong.copyWith(fontSize: 14),
              ),
            ),
          ),
          Switch.adaptive(
            value: active,
            onChanged: onChanged,
            activeColor: AppColors.orangeNormal,
          ),
        ],
      ),
    );
  }
}

class _ConsentLine extends StatelessWidget {
  const _ConsentLine({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Checkbox(
              value: value,
              onChanged: (next) => onChanged(next ?? false),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              side: const BorderSide(color: AppColors.earth, width: 1.5),
            ),
          ),
          const HGap(AppSpacing.sm),
          Expanded(
            child: Text(
              'Dibaca di perangkat ini saja.',
              style: AppTypography.meta,
            ),
          ),
        ],
      ),
    );
  }
}

class _ShieldLine extends StatelessWidget {
  const _ShieldLine({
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
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.7),
          borderRadius: AppRadius.pillAll,
          border: Border.all(color: AppColors.clay),
        ),
        child: Row(
          children: [
            Icon(
              active ? Icons.shield_rounded : Icons.shield_outlined,
              size: 18,
              color: active ? AppColors.safeInk : AppColors.earth,
            ),
            const HGap(AppSpacing.sm),
            Expanded(
              child: Text(
                active ? 'Shield aktif' : 'Shield diam',
                style: AppTypography.bodyStrong.copyWith(fontSize: 14),
              ),
            ),
            if (count > 0)
              Text('$count', style: AppTypography.meta)
            else
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12,
                color: AppColors.earth,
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
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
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
                  Text(relativeTime(report.createdAt), style: AppTypography.meta),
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
