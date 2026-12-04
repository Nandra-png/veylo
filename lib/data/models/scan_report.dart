import 'evidence.dart';
import 'verdict_level.dart';

enum ScanKind { link, message, image }

extension ScanKindX on ScanKind {
  String get label => switch (this) {
        ScanKind.link => 'Tautan',
        ScanKind.message => 'Pesan',
        ScanKind.image => 'Tangkapan layar',
      };
}

class ScanReport {
  const ScanReport({
    required this.id,
    required this.target,
    required this.kind,
    required this.level,
    required this.score,
    required this.evidences,
    required this.createdAt,
    this.links = const [],
    this.sourceLabel = '',
  });

  final String id;
  final String target;
  final ScanKind kind;
  final VerdictLevel level;
  final int score;
  final List<Evidence> evidences;
  final DateTime createdAt;
  final List<String> links;
  final String sourceLabel;

  String get displayTarget {
    if (target.length <= 64) return target;
    return '${target.substring(0, 61)}...';
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'target': target,
        'kind': kind.name,
        'level': level.name,
        'score': score,
        'evidences': evidences.map((item) => item.toJson()).toList(),
        'createdAt': createdAt.toIso8601String(),
        'links': links,
        'sourceLabel': sourceLabel,
      };

  factory ScanReport.fromJson(Map<String, dynamic> json) => ScanReport(
        id: json['id'] as String? ?? '',
        target: json['target'] as String? ?? '',
        kind: ScanKind.values.firstWhere(
          (item) => item.name == json['kind'],
          orElse: () => ScanKind.link,
        ),
        level: VerdictLevel.values.firstWhere(
          (item) => item.name == json['level'],
          orElse: () => VerdictLevel.safe,
        ),
        score: (json['score'] as num?)?.toInt() ?? 0,
        evidences: (json['evidences'] as List<dynamic>? ?? [])
            .map((item) => Evidence.fromJson(item as Map<String, dynamic>))
            .toList(),
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
        links: (json['links'] as List<dynamic>? ?? []).cast<String>(),
        sourceLabel: json['sourceLabel'] as String? ?? '',
      );
}
