import 'evidence.dart';
import 'verdict_level.dart';

class AnalysisResult {
  const AnalysisResult({
    required this.level,
    required this.score,
    required this.evidences,
    this.links = const [],
    this.summary = '',
  });

  final VerdictLevel level;
  final int score;
  final List<Evidence> evidences;
  final List<String> links;
  final String summary;

  static const empty = AnalysisResult(
    level: VerdictLevel.safe,
    score: 0,
    evidences: [],
  );
}
