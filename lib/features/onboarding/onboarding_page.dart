import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/primary_button.dart';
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
                  children: const [
                    _Slide(
                      mood: MascotMood.main,
                      title: 'Berhenti sebentar sebelum kamu klik.',
                      body:
                          'Tautan dan berkas datang saat kamu sedang sibuk. Veylo memberi jeda kecil untuk memeriksa sebelum keputusan diambil.',
                    ),
                    _Slide(
                      mood: MascotMood.suspicious,
                      title: 'Aku membaca pola, bukan menebak nasib.',
                      body:
                          'Domain samaran, tautan pendek, permintaan kode rahasia, dan berkas APK bisa dikenali dari bentuknya. Semua terjadi di HP kamu.',
                    ),
                    _Slide(
                      mood: MascotMood.danger,
                      title: 'Kalau sudah terjadi, ada langkahnya.',
                      body:
                          'Response Center menyusun urutan tindakan untuk uang yang sudah transfer, OTP yang sudah dibagikan, dan APK yang sudah terpasang.',
                    ),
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
                () => PrimaryButton(
                  label: controller.page.value == OnboardingController.total - 1
                      ? 'Mulai pakai Veylo'
                      : 'Lanjut',
                  icon: controller.page.value == OnboardingController.total - 1
                      ? Icons.check_rounded
                      : null,
                  onPressed: controller.next,
                ),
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
