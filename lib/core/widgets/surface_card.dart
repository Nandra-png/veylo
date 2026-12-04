import 'package:flutter/material.dart';

import '../design/design.dart';
import 'pressable.dart';

class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.color = AppColors.white,
    this.borderColor = AppColors.clay,
    this.radius = AppRadius.lg,
    this.onTap,
    this.shadow = false,
  });

  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final Color borderColor;
  final double radius;
  final VoidCallback? onTap;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    final body = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor),
        boxShadow: shadow ? AppElevation.card : AppElevation.none,
      ),
      child: child,
    );
    if (onTap == null) return body;
    return Pressable(onTap: onTap, scale: 0.985, child: body);
  }
}
