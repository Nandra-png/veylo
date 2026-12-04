enum VerdictLevel { safe, caution, danger }

extension VerdictLevelX on VerdictLevel {
  String get label => switch (this) {
        VerdictLevel.safe => 'Tampak aman',
        VerdictLevel.caution => 'Perlu dicek',
        VerdictLevel.danger => 'Berbahaya',
      };

  String get shortLabel => switch (this) {
        VerdictLevel.safe => 'Aman',
        VerdictLevel.caution => 'Curiga',
        VerdictLevel.danger => 'Bahaya',
      };

  int get rank => switch (this) {
        VerdictLevel.safe => 0,
        VerdictLevel.caution => 1,
        VerdictLevel.danger => 2,
      };
}

VerdictLevel verdictFromScore(int score) {
  if (score >= 55) return VerdictLevel.danger;
  if (score >= 22) return VerdictLevel.caution;
  return VerdictLevel.safe;
}

VerdictLevel worstOf(Iterable<VerdictLevel> levels) {
  var result = VerdictLevel.safe;
  for (final level in levels) {
    if (level.rank > result.rank) result = level;
  }
  return result;
}
