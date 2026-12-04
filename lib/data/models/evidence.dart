enum EvidenceSeverity { note, watch, risk }

class Evidence {
  const Evidence({
    required this.code,
    required this.title,
    required this.detail,
    this.severity = EvidenceSeverity.watch,
  });

  final String code;
  final String title;
  final String detail;
  final EvidenceSeverity severity;

  Map<String, dynamic> toJson() => {
        'code': code,
        'title': title,
        'detail': detail,
        'severity': severity.name,
      };

  factory Evidence.fromJson(Map<String, dynamic> json) => Evidence(
        code: json['code'] as String? ?? '',
        title: json['title'] as String? ?? '',
        detail: json['detail'] as String? ?? '',
        severity: EvidenceSeverity.values.firstWhere(
          (item) => item.name == json['severity'],
          orElse: () => EvidenceSeverity.watch,
        ),
      );
}
