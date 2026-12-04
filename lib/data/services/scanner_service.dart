import '../models/analysis_result.dart';
import '../models/scan_report.dart';
import '../analyzers/text_analyzer.dart';
import '../analyzers/url_analyzer.dart';

class ScannerService {
  const ScannerService();

  static const _url = UrlAnalyzer();
  static const _text = TextAnalyzer();

  AnalysisResult inspectLink(String input) => _url.analyze(input);

  AnalysisResult inspectText(String input) => _text.analyze(input);

  ScanReport buildReport({
    required String target,
    required ScanKind kind,
    required AnalysisResult result,
    String sourceLabel = '',
  }) {
    return ScanReport(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      target: target.trim(),
      kind: kind,
      level: result.level,
      score: result.score,
      evidences: result.evidences,
      createdAt: DateTime.now(),
      links: result.links,
      sourceLabel: sourceLabel,
    );
  }

  ScanReport scanLink(String input) => buildReport(
        target: input,
        kind: ScanKind.link,
        result: inspectLink(input),
      );

  ScanReport scanMessage(String input, {String sourceLabel = ''}) => buildReport(
        target: input,
        kind: ScanKind.message,
        result: inspectText(input),
        sourceLabel: sourceLabel,
      );

  ScanReport scanImageText(String input, {String sourceLabel = ''}) =>
      buildReport(
        target: input,
        kind: ScanKind.image,
        result: inspectText(input),
        sourceLabel: sourceLabel,
      );
}
