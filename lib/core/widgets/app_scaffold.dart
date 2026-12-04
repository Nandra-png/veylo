import 'package:flutter/material.dart';

import '../design/design.dart';
import 'nav_bar.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.child,
    this.nav = true,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
    this.resizeToAvoidBottomInset = true,
  });

  final Widget child;
  final bool nav;
  final EdgeInsets padding;
  final bool resizeToAvoidBottomInset;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      backgroundColor: AppColors.cream,
      body: Stack(
        children: [
          const Positioned.fill(child: CustomPaint(painter: _TexturePainter())),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: padding.copyWith(
                bottom: nav ? AppSpacing.navHeight + AppSpacing.xl : padding.bottom,
              ),
              child: child,
            ),
          ),
          if (nav) const Positioned(left: 0, right: 0, bottom: 0, child: NavBar()),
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
