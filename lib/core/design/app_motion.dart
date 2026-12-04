import 'package:flutter/animation.dart';

abstract final class AppMotion {
  static const fast = Duration(milliseconds: 160);
  static const base = Duration(milliseconds: 240);
  static const slow = Duration(milliseconds: 420);
  static const breathe = Duration(milliseconds: 2600);
  static const hold = Duration(milliseconds: 1400);

  static const Curve enter = Cubic(0.22, 1, 0.36, 1);
  static const Curve exit = Cubic(0.4, 0, 1, 1);
  static const Curve gentle = Curves.easeInOutCubic;
}
