import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/widgets/gap.dart';
import '../../core/widgets/mascot_view.dart';
import '../../core/widgets/pressable.dart';
import 'hold_controller.dart';

class HoldPage extends StatefulWidget {
  const HoldPage({super.key});

  @override
  State<HoldPage> createState() => _HoldPageState();
}

class _HoldPageState extends State<HoldPage> {
  late final HoldController controller;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<HoldController>()) {
      Get.delete<HoldController>(force: true);
    }
    controller = Get.put(HoldController(Get.arguments as String));
  }

  @override
  void dispose() {
    if (Get.isRegistered<HoldController>() &&
        identical(Get.find<HoldController>(), controller)) {
      Get.delete<HoldController>(force: true);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
          child: Column(
            children: [
              const Spacer(),
              const _Pulse(),
              const VGap(AppSpacing.xl),
              Text(
                'Tahan sebentar.',
                style: AppTypography.h1,
                textAlign: TextAlign.center,
              ),
              const VGap(AppSpacing.sm),
              Text(
                'Aku membaca tautan ini di perangkatmu. Tidak ada yang dibuka.',
                style: AppTypography.body,
                textAlign: TextAlign.center,
              ),
              const VGap(AppSpacing.lg),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: AppRadius.pillAll,
                  border: Border.all(color: AppColors.clay),
                ),
                child: Text(
                  controller.target,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.meta.copyWith(color: AppColors.charcoal),
                ),
              ),
              const VGap(AppSpacing.xl),
              Obx(
                () => Column(
                  children: [
                    for (
                      var index = 0;
                      index < HoldController.steps.length;
                      index++
                    ) ...[
                      _StepRow(
                        label: HoldController.steps[index],
                        done: controller.stage.value > index,
                        active: controller.stage.value == index,
                      ),
                      if (index != HoldController.steps.length - 1)
                        const VGap(AppSpacing.sm),
                    ],
                  ],
                ),
              ),
              const Spacer(),
              Pressable(
                onTap: controller.cancel,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Text(
                    'Batalkan',
                    style: AppTypography.bodyStrong.copyWith(
                      color: AppColors.earth,
                    ),
                  ),
                ),
              ),
              const VGap(AppSpacing.md),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.label,
    required this.done,
    required this.active,
  });

  final String label;
  final bool done;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AnimatedContainer(
          duration: AppMotion.base,
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: done
                ? AppColors.safeSurface
                : active
                ? AppColors.orangeLight
                : AppColors.oatmeal,
            shape: BoxShape.circle,
            border: Border.all(
              color: done
                  ? AppColors.safeInk.withValues(alpha: 0.3)
                  : AppColors.clay,
            ),
          ),
          child: done
              ? const Icon(
                  Icons.check_rounded,
                  size: 13,
                  color: AppColors.safeInk,
                )
              : active
              ? const Padding(
                  padding: EdgeInsets.all(5),
                  child: CircularProgressIndicator(
                    strokeWidth: 1.8,
                    color: AppColors.orangeNormal,
                  ),
                )
              : null,
        ),
        const HGap(AppSpacing.sm),
        Text(
          label,
          style: AppTypography.body.copyWith(
            color: done || active ? AppColors.ink : AppColors.earth,
            fontWeight: active ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _Pulse extends StatefulWidget {
  const _Pulse();

  @override
  State<_Pulse> createState() => _PulseState();
}

class _PulseState extends State<_Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2000),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 220,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              for (var index = 0; index < 3; index++)
                Builder(
                  builder: (context) {
                    final progress = (_controller.value + index / 3) % 1;
                    return Container(
                      width: 140 + progress * 70,
                      height: 140 + progress * 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.orangeNormal.withValues(
                            alpha: (1 - progress) * 0.35,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              Transform.scale(
                scale: 1 + math.sin(_controller.value * math.pi * 2) * 0.02,
                child: child,
              ),
            ],
          );
        },
        child: const MascotView(mood: MascotMood.main, size: 150),
      ),
    );
  }
}
