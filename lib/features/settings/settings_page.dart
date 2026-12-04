import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../core/design/design.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/info_note.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/surface_card.dart';
import '../../data/services/settings_service.dart';
import '../../data/services/share_intake_service.dart';
import '../../data/services/shield_service.dart';
import '../shell/shell_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsService>();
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
              Text('Pengaturan', style: AppTypography.h1),
              const VGap(AppSpacing.lg),
              const SectionHeader(title: 'Perlindungan', eyebrow: 'Kontrolmu'),
              const VGap(AppSpacing.sm),
              Obx(
                () => SurfaceCard(
                  child: Column(
                    children: [
                      _ToggleRow(
                        icon: Icons.link_rounded,
                        title: 'Cek tautan sebelum dibuka',
                        value: settings.linkProtection.value,
                        onChanged: (value) async {
                          await settings.setLinkProtection(value);
                        },
                      ),
                      const Divider(),
                      _ToggleRow(
                        icon: Icons.content_paste_rounded,
                        title: 'Pantau tautan yang disalin',
                        value: settings.clipboardWatch.value,
                        onChanged: (value) async {
                          await settings.setClipboardWatch(value);
                          final shield = Get.find<ShieldService>();
                          value ? shield.start() : shield.stop();
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const VGap(AppSpacing.xl),
              const SectionHeader(title: 'Privasi', eyebrow: 'Di perangkatmu'),
              const VGap(AppSpacing.sm),
              SurfaceCard(
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.lock_outline_rounded,
                          size: 20,
                          color: AppColors.charcoal,
                        ),
                        const HGap(AppSpacing.sm),
                        Expanded(
                          child: Text(
                            'Pemeriksaan berjalan lokal',
                            style: AppTypography.h4.copyWith(fontSize: 14),
                          ),
                        ),
                        const Icon(
                          Icons.check_circle_rounded,
                          size: 18,
                          color: AppColors.safeInk,
                        ),
                      ],
                    ),
                    const VGap(AppSpacing.md),
                    const Divider(),
                    const VGap(AppSpacing.md),
                    const InfoNote(
                      text: 'Riwayat disimpan di perangkat ini. Tidak ada tautan, gambar, atau isi pesan yang dikirim ke server.',
                    ),
                  ],
                ),
              ),
              const VGap(AppSpacing.xl),
              const SectionHeader(title: 'Aplikasi', eyebrow: 'Tentang Veylo'),
              const VGap(AppSpacing.sm),
              SurfaceCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _HandlerRow(),
                    const Divider(height: 1),
                    _SettingsRow(
                      label: 'Ulangi perkenalan',
                      icon: Icons.replay_rounded,
                      onTap: () async {
                        await settings.resetOnboarding();
                        Get.offAllNamed(Routes.onboarding);
                      },
                    ),
                    const Divider(height: 1),
                    _SettingsRow(
                      label: 'Buka Response Center',
                      icon: Icons.health_and_safety_rounded,
                      onTap: () => Get.offAll(
                        () => const ShellPage(initialIndex: 2),
                        transition: Transition.fade,
                      ),
                    ),
                    const Divider(height: 1),
                    const _SettingsRow(
                      label: 'Versi',
                      icon: Icons.info_outline_rounded,
                      trailing: '1.0.0',
                    ),
                  ],
                ),
              ),
              const VGap(AppSpacing.xl),
              Text(
                'Veylo membantu membaca pola risiko. Veylo tidak menjamin sebuah tautan aman dan tidak menggantikan laporan resmi ke bank atau polisi.',
                style: AppTypography.meta.copyWith(height: 1.6),
              ),
              const VGap(AppSpacing.md),
              Center(
                child: Text(
                  'PAUSE. UNDERSTAND. ACT.',
                  style: AppTypography.caption.copyWith(color: AppColors.earth),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HandlerRow extends StatefulWidget {
  @override
  State<_HandlerRow> createState() => _HandlerRowState();
}

class _HandlerRowState extends State<_HandlerRow> {
  bool? active;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final value = await Get.find<ShareIntakeService>().isLinkHandler();
    if (mounted) setState(() => active = value);
  }

  Future<void> _request() async {
    await Get.find<ShareIntakeService>().requestHandlerRole();
    await Future<void>.delayed(const Duration(milliseconds: 400));
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final isActive = active == true;
    return Pressable(
      onTap: _request,
      scale: 0.99,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Icon(
              isActive ? Icons.verified_rounded : Icons.link_rounded,
              size: 20,
              color: isActive ? AppColors.safeInk : AppColors.charcoal,
            ),
            const HGap(AppSpacing.sm),
            Expanded(
              child: Text(
                isActive
                    ? 'Veylo menangani link'
                    : 'Jadikan Veylo pemeriksa link',
                style: AppTypography.bodyStrong.copyWith(fontSize: 14),
              ),
            ),
            Text(
              isActive ? 'Aktif' : 'Atur',
              style: AppTypography.meta.copyWith(
                color: isActive
                    ? AppColors.safeInk
                    : AppColors.orangeNormalHover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.charcoal),
        const HGap(AppSpacing.sm),
        Expanded(
          child: Text(
            title,
            style: AppTypography.bodyStrong.copyWith(fontSize: 14),
          ),
        ),
        Switch.adaptive(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.orangeNormal,
        ),
      ],
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.label,
    required this.icon,
    this.onTap,
    this.trailing,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      scale: 0.99,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppColors.charcoal),
            const HGap(AppSpacing.sm),
            Expanded(
              child: Text(
                label,
                style: AppTypography.bodyStrong.copyWith(fontSize: 14),
              ),
            ),
            if (trailing != null)
              Text(trailing!, style: AppTypography.meta)
            else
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
