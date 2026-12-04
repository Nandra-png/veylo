import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../design/design.dart';

enum MascotMood { main, safe, suspicious, danger, wave }

extension MascotMoodX on MascotMood {
  String get asset => switch (this) {
        MascotMood.main => 'assets/mascot/mascot_main.png',
        MascotMood.safe => 'assets/mascot/mascot_safe.png',
        MascotMood.suspicious => 'assets/mascot/mascot_suspicious.png',
        MascotMood.danger => 'assets/mascot/mascot_danger.png',
        MascotMood.wave => 'assets/mascot/mascot_wave.png',
      };
}

class MascotView extends StatelessWidget {
  const MascotView({
    super.key,
    this.mood = MascotMood.main,
    this.size = 160,
    this.animate = false,
  });

  final MascotMood mood;
  final double size;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      mood.asset,
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
    );
    if (!animate) {
      return Semantics(label: 'Maskot Veylo', image: true, child: image);
    }
    return _FloatingMascot(size: size, child: image);
  }
}

class _FloatingMascot extends StatefulWidget {
  const _FloatingMascot({required this.size, required this.child});

  final double size;
  final Widget child;

  @override
  State<_FloatingMascot> createState() => _FloatingMascotState();
}

class _FloatingMascotState extends State<_FloatingMascot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.breathe,
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        final dy = math.sin(t * math.pi * 2) * 5;
        final scale = 1 + math.sin(t * math.pi * 2) * 0.008;
        return Transform.translate(
          offset: Offset(0, dy),
          child: Transform.scale(scale: scale, child: child),
        );
      },
      child: widget.child,
    );
  }
}
