import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/info_note.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/surface_card.dart';
import '../../core/widgets/veylo_header.dart';
import 'lens_controller.dart';

class LensPage extends StatelessWidget {
  const LensPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LensController());
    return AppScaffold(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VGap(AppSpacing.sm),
            const VeyloHeader(),
            const VGap(AppSpacing.xl),
            Text('Lens', style: AppTypography.h1),
            const VGap(AppSpacing.xs),
            Text(
              'Tempel pesan atau tangkapan layar. Aku cari tautan, permintaan kode rahasia, dan tekanan waktu di dalamnya.',
              style: AppTypography.body,
            ),
            const VGap(AppSpacing.lg),
            Obx(
              () => Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: AppRadius.lgAll,
                  border: Border.all(color: AppColors.clay),
                ),
                child: Column(
                  children: [
                    if (controller.imagePath.value == null)
                      const MascotView(mood: MascotMood.main, size: 108)
                    else
                      ClipRRect(
                        borderRadius: AppRadius.mdAll,
                        child: Image.file(
                          File(controller.imagePath.value!),
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    const VGap(AppSpacing.md),
                    Text(
                      controller.hasImage
                          ? 'Tangkapan layar siap dibaca'
                          : 'Tambah tangkapan layar atau pesan',
                      style: AppTypography.h3,
                      textAlign: TextAlign.center,
                    ),
                    const VGap(AppSpacing.xs),
                    Text(
                      'OCR berjalan di perangkat. Gambar tidak diunggah ke mana pun.',
                      style: AppTypography.meta.copyWith(
                        color: AppColors.charcoal,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const VGap(AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: _SoftAction(
                            label: 'Pilih gambar',
                            icon: Icons.image_outlined,
                            onTap: controller.pickImage,
                          ),
                        ),
                        const HGap(AppSpacing.xs),
                        Expanded(
                          child: _SoftAction(
                            label: 'Tempel pesan',
                            icon: Icons.content_paste_rounded,
                            onTap: controller.pasteMessage,
                          ),
                        ),
                      ],
                    ),
                    const VGap(AppSpacing.md),
                    Obx(
                      () => controller.busy.value
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.orangeNormal,
                                  ),
                                ),
                                const HGap(AppSpacing.xs),
                                Text(
                                  controller.stage.value,
                                  style: AppTypography.meta,
                                ),
                              ],
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
            const VGap(AppSpacing.md),
            Obx(
              () => AppTextField(
                controller: controller.text,
                hint: 'Tempel isi pesan di sini...',
                maxLines: 6,
                minLines: 4,
                onChanged: controller.onChanged,
              ),
            ),
            const VGap(AppSpacing.lg),
            SectionHeader(
              title: 'Yang diperiksa',
              eyebrow: 'Semua di perangkat',
            ),
            const VGap(AppSpacing.sm),
            SurfaceCard(
              color: AppColors.oatmeal,
              borderColor: AppColors.oatmeal,
              child: Column(
                children: const [
                  _CheckLine('Tautan di dalam pesan'),
                  VGap(AppSpacing.xs),
                  _CheckLine('Permintaan OTP, PIN, atau password'),
                  VGap(AppSpacing.xs),
                  _CheckLine('Tekanan waktu dan janji hadiah'),
                ],
              ),
            ),
            const VGap(AppSpacing.lg),
            Obx(
              () => PrimaryButton(
                label: 'Periksa isi pesan',
                icon: Icons.travel_explore_rounded,
                onPressed: controller.draft.value.trim().length < 4
                    ? null
                    : controller.analyze,
              ),
            ),
            const VGap(AppSpacing.md),
            const InfoNote(
              text:
                  'Veylo tidak membuka tautan di dalam pesan. Hanya bentuk dan kata-katanya yang dibaca.',
            ),
            const VGap(AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}

class _CheckLine extends StatelessWidget {
  const _CheckLine(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.check_rounded,
          size: 16,
          color: AppColors.safeInk,
        ),
        const HGap(AppSpacing.xs),
        Expanded(
          child: Text(
            label,
            style: AppTypography.meta.copyWith(color: AppColors.charcoal),
          ),
        ),
      ],
    );
  }
}

class _SoftAction extends StatelessWidget {
  const _SoftAction({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: AppColors.orangeLight,
          borderRadius: AppRadius.mdAll,
          border: Border.all(color: AppColors.orangeLightActive),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: AppColors.ink),
            const HGap(AppSpacing.xs),
            Text(
              label,
              style: AppTypography.button.copyWith(
                color: AppColors.ink,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
