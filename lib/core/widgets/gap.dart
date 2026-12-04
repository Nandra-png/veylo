import 'package:flutter/widgets.dart';

class VGap extends StatelessWidget {
  const VGap(this.size, {super.key});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox(height: size);
}

class HGap extends StatelessWidget {
  const HGap(this.size, {super.key});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox(width: size);
}

class SpacerFlex extends StatelessWidget {
  const SpacerFlex({super.key, this.flex = 1});

  final int flex;

  @override
  Widget build(BuildContext context) => Expanded(child: SizedBox.expand());
}
