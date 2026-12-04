import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/secondary_button.dart';
import '../../data/services/share_intake_service.dart';

Future<void> askHandlerRole() async {
  final intake = Get.find<ShareIntakeService>();
  final accepted = await Get.dialog<bool>(
    barrierDismissible: true,
    Dialog(
      backgroundColor: AppColors.cream,
      insetPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: MascotView(mood: MascotMood.suspicious, size: 96, animate: true),
            ),
            const VGap(AppSpacing.md),
            Text('Izinkan Veylo memeriksa link?', style: AppTypography.h2),
            const VGap(AppSpacing.xs),
            Text(
              'Android akan bertanya apakah Veylo boleh membuka tautan. Setelah itu setiap link yang kamu tekan mampir ke Veylo dulu.',
              style: AppTypography.body,
            ),
            const VGap(AppSpacing.lg),
            PrimaryButton(
              label: 'Izinkan',
              onPressed: () => Get.back(result: true),
            ),
            const VGap(AppSpacing.sm),
            SecondaryButton(
              label: 'Nanti saja',
              onPressed: () => Get.back(result: false),
            ),
          ],
        ),
      ),
    ),
  );
  if (accepted == true) await intake.requestHandlerRole();
}
