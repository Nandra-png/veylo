import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/design/design.dart';
import '../../core/widgets/nav_bar.dart';
import '../home/home_page.dart';
import '../lens/lens_page.dart';
import '../response/response_page.dart';
import 'shell_controller.dart';

class ShellPage extends StatefulWidget {
  const ShellPage({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage> {
  late final ShellController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<ShellController>()
        ? Get.find<ShellController>()
        : Get.put(ShellController());
    controller.setIndex(widget.initialIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Stack(
        children: [
          const Positioned.fill(child: CustomPaint(painter: _TexturePainter())),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: AppSpacing.navHeight + AppSpacing.sm,
              ),
              child: Obx(() {
                final index = controller.index.value;
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeIn,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.02),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  child: KeyedSubtree(
                    key: ValueKey(index),
                    child: switch (index) {
                      1 => const LensPage(),
                      2 => const ResponsePage(),
                      _ => const HomePage(),
                    },
                  ),
                );
              }),
            ),
          ),
          const Positioned(left: 0, right: 0, bottom: 0, child: NavBar()),
        ],
      ),
    );
  }
}

class _TexturePainter extends CustomPainter {
  const _TexturePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final top = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.orangeLight.withValues(alpha: 0.9),
          AppColors.cream.withValues(alpha: 0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.92, size.height * 0.04),
          radius: size.width * 0.75,
        ),
      );
    canvas.drawRect(Offset.zero & size, top);

    final bottom = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.safeSurface.withValues(alpha: 0.8),
          AppColors.cream.withValues(alpha: 0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.05, size.height * 0.86),
          radius: size.width * 0.7,
        ),
      );
    canvas.drawRect(Offset.zero & size, bottom);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
