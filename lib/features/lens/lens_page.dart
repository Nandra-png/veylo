import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/surface_card.dart';
import '../../core/widgets/veylo_header.dart';
import 'lens_controller.dart';

class LensPage extends StatelessWidget {
  const LensPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LensController());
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
          const VeyloHeader(),
          const VGap(AppSpacing.comfortable),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: Text('Lens', style: AppTypography.h1)),
              const MascotView(mood: MascotMood.main, size: 48),
            ],
          ),
          const VGap(AppSpacing.xs),
          Text(
            'Baca teks dari gambar, langsung di perangkat.',
            style: AppTypography.body.copyWith(color: AppColors.charcoal),
          ),
          const VGap(AppSpacing.lg),
          Obx(
            () => SurfaceCard(
              child: Column(
                children: [
                  if (controller.imagePath.value == null)
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.orangeLight,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(color: AppColors.orangeLightActive),
                      ),
                      child: const Icon(
                        Icons.add_photo_alternate_outlined,
                        size: 26,
                        color: AppColors.orangeNormalHover,
                      ),
                    )
                  else
                    ClipRRect(
                      borderRadius: AppRadius.mdAll,
                      child: Image.file(
                        File(controller.imagePath.value!),
                        height: 156,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  const VGap(AppSpacing.md),
                  Text(
                    controller.hasImage ? 'Siap dibaca' : 'Pilih gambar',
                    style: AppTypography.h3,
                  ),
                  const VGap(AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: _SoftAction(
                          label: 'Gambar',
                          icon: Icons.image_outlined,
                          onTap: controller.pickImage,
                        ),
                      ),
                      const HGap(AppSpacing.xs),
                      Expanded(
                        child: _SoftAction(
                          label: 'Tempel',
                          icon: Icons.content_paste_rounded,
                          onTap: controller.pasteMessage,
                        ),
                      ),
                    ],
                  ),
                  Obx(
                    () => controller.busy.value
                        ? Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.md),
                            child: Text(
                              controller.stage.value,
                              style: AppTypography.meta,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
          const VGap(AppSpacing.md),
          AppTextField(
            controller: controller.text,
            hint: 'Atau tempel pesan',
            maxLines: 5,
            minLines: 4,
            onChanged: controller.onChanged,
          ),
          const VGap(AppSpacing.md),
          Obx(
            () => PrimaryButton(
              label: 'Periksa pesan',
              onPressed: controller.draft.value.trim().length < 4
                  ? null
                  : controller.analyze,
            ),
          ),
        ],
      ),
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
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.oatmeal,
          borderRadius: AppRadius.pillAll,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: AppColors.ink),
            const HGap(AppSpacing.xs),
            Text(label, style: AppTypography.button.copyWith(fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
