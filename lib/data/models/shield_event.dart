import 'verdict_level.dart';

class ShieldEvent {
  const ShieldEvent({
    required this.link,
    required this.level,
    required this.capturedAt,
  });

  final String link;
  final VerdictLevel level;
  final DateTime capturedAt;
}
