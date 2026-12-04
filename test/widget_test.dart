import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:veylo/core/design/design.dart';
import 'package:veylo/core/widgets/mascot_view.dart';
import 'package:veylo/core/widgets/verdict_badge.dart';
import 'package:veylo/data/models/verdict_level.dart';

void main() {
  testWidgets('verdict badge shows the level label', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: VerdictBadge(level: VerdictLevel.danger),
          ),
        ),
      ),
    );
    expect(find.text(VerdictLevel.danger.shortLabel.toUpperCase()), findsOneWidget);
  });

  testWidgets('mascot renders the matching asset', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: MascotView(mood: MascotMood.safe, size: 120),
          ),
        ),
      ),
    );
    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, 'assets/mascot/mascot_safe.png');
    expect(AppColors.cream, isNot(AppColors.white));
  });
}
