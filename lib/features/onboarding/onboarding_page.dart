import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/info_note.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/surface_card.dart';

import 'onboarding_controller.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: controller.finish,
                  child: Text(
                    'Lewati',
                    style: AppTypography.bodyStrong.copyWith(
                      color: AppColors.earth,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView(
                  controller: controller.pageController,
                  onPageChanged: controller.onPageChanged,
                  children: [
                    const _Slide(
                      mood: MascotMood.main,
                      title: 'Berhenti sebentar sebelum kamu klik.',
                      body:
                          'Tautan dan berkas datang saat kamu sedang sibuk. Veylo memberi jeda kecil untuk memeriksa sebelum keputusan diambil.',
                    ),
                    const _Slide(
                      mood: MascotMood.suspicious,
                      title: 'Aku membaca pola, bukan menebak nasib.',
                      body:
                          'Domain samaran, tautan pendek, permintaan kode rahasia, dan berkas APK bisa dikenali dari bentuknya. Semua terjadi di HP kamu.',
                    ),
                    _PermissionSlide(controller: controller),
                  ],
                ),
              ),
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    OnboardingController.total,
                    (index) => AnimatedContainer(
                      duration: AppMotion.base,
                      margin: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.micro,
                      ),
                      width: controller.page.value == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: controller.page.value == index
                            ? AppColors.orangeNormal
                            : AppColors.clay,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                  ),
                ),
              ),
              const VGap(AppSpacing.lg),
              Obx(
                () {
                  final isLast =
                      controller.page.value == OnboardingController.total - 1;
                  final canStart = controller.canStart;
                  return PrimaryButton(
                    label: isLast ? 'Mulai pakai Veylo' : 'Lanjut',
                    icon: isLast ? Icons.check_rounded : null,
                    onPressed:
                        isLast && !canStart ? null : controller.next,
                  );
                },
              ),
              const VGap(AppSpacing.md),
              Text(
                'PAUSE. UNDERSTAND. ACT.',
                style: AppTypography.caption.copyWith(color: AppColors.earth),
              ),
              const VGap(AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}

class _PermissionSlide extends StatelessWidget {
  const _PermissionSlide({required this.controller});

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: MascotView(mood: MascotMood.wave, size: 170, animate: true),
          ),
          const VGap(AppSpacing.lg),
          Text('Izin sebelum mulai.', style: AppTypography.h1),
          const VGap(AppSpacing.sm),
          Text(
            'Aktifkan perlindungan yang kamu mau. Kamu bisa ubah ini kapan saja di Pengaturan.',
            style: AppTypography.body,
          ),
          const VGap(AppSpacing.md),
          Obx(
            () => _PermissionTile(
              icon: Icons.link_rounded,
              title: 'Cek tautan yang dibuka',
              body:
                  'Saat kamu memilih Veylo sebagai pembuka link, Veylo akan memeriksa link sebelum browser dibuka.',
              value: controller.settings.linkProtection.value,
              onChanged: controller.setLinkProtection,
            ),
          ),
          const VGap(AppSpacing.sm),
          Obx(
            () => _PermissionTile(
              icon: Icons.content_paste_rounded,
              title: 'Pantau tautan yang disalin',
              body:
                  'Veylo membaca tautan di clipboard saat aplikasi aktif. Tidak ada data yang dikirim ke server.',
              value: controller.settings.clipboardWatch.value,
              onChanged: controller.setClipboardWatch,
            ),
          ),
          const VGap(AppSpacing.sm),
          Obx(
            () => _PermissionTile(
              icon: Icons.verified_user_outlined,
              title: 'Saya setuju pemeriksaan lokal',
              body:
                  'Veylo memproses tautan dan teks di perangkat ini. Hasil bisa salah, jadi tetap cek sebelum bertindak.',
              value: controller.settings.consentGiven.value,
              onChanged: controller.setConsent,
            ),
          ),
          const VGap(AppSpacing.sm),
          const InfoNote(
            text:
                'Untuk mencegat link dari WhatsApp/browser, pilih Veylo saat Android bertanya aplikasi pembuka link. Ini bisa dimatikan kapan saja.',
          ),
        ],
      ),
    );
  }
}

class _PermissionTile extends StatelessWidget {
  const _PermissionTile({
    required this.icon,
    required this.title,
    required this.body,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.orangeLight,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(icon, size: 18, color: AppColors.orangeNormalHover),
          ),
          const HGap(AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.bodyStrong.copyWith(fontSize: 14)),
                const VGap(AppSpacing.micro),
                Text(body, style: AppTypography.meta.copyWith(height: 1.5)),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.orangeNormal,
          ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  const _Slide({
    required this.mood,
    required this.title,
    required this.body,
  });

  final MascotMood mood;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: MascotView(mood: mood, size: 220, animate: true)),
        const VGap(AppSpacing.xl),
        Text(title, style: AppTypography.h1),
        const VGap(AppSpacing.md),
        Text(body, style: AppTypography.body),
      ],
    );
  }
}
