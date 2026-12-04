import 'package:flutter/material.dart';


abstract final class AppElevation {
  static const List<BoxShadow> floating = [
    BoxShadow(
      color: Color(0x143D342C),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x0A3D342C),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> none = [];
}
