import '../models/analysis_result.dart';
import '../models/evidence.dart';
import '../models/verdict_level.dart';
import 'url_analyzer.dart';

class TextAnalyzer {
  const TextAnalyzer();

  static final _linkPattern = RegExp(
    r'(https?:\/\/[^\s<>"]+|[a-z0-9][a-z0-9\-]*(?:\.[a-z0-9\-]+)*\.(?:com|id|net|org|xyz|top|link|click|site|online|store|app|co|me|ly|gl|tk|ml|ga|cf|gq|info|biz|shop|live|icu|buzz)(?:\/[^\s<>"]*)?)',
    caseSensitive: false,
  );

  static const _urgency = <String>[
    'segera', 'sekarang juga', 'hari ini', '24 jam', 'terakhir',
    'diblokir', 'blokir', 'suspend', 'ditangguhkan', 'kadaluarsa',
    'jangan sampai', 'buruan', 'terbatas',
  ];

  static const _secretRequest = <String>[
    'otp', 'kode verifikasi', 'kode rahasia', 'pin', 'password',
    'sandi', 'kode akses', 'token',
  ];

  static const _money = <String>[
    'transfer', 'rekening', 'uang muka', 'dp', 'biaya admin',
    'biaya kirim', 'bayar dulu', 'top up', 'saldo',
  ];

  static const _prize = <String>[
    'selamat', 'menang', 'hadiah', 'undian', 'gratis', 'klaim',
    'cashback', 'voucher', 'reward',
  ];

  static const _apk = <String>[
    '.apk', 'install aplikasi', 'pasang aplikasi', 'unduh aplikasi',
    'download aplikasi',
  ];

  static const _secrecy = <String>[
    'jangan bilang', 'jangan beritahu', 'rahasia', 'jangan lapor',
    'jangan konfirmasi',
  ];

  AnalysisResult analyze(String text) {
    final value = text.trim();
    if (value.isEmpty) {
      return const AnalysisResult(
        level: VerdictLevel.safe,
        score: 0,
        evidences: [
          Evidence(
            code: 'empty-text',
            title: 'Belum ada isi pesan',
            detail: 'Tempel isi pesan atau tangkapan layar yang ingin diperiksa.',
            severity: EvidenceSeverity.note,
          ),
        ],
      );
    }

    final lower = value.toLowerCase();
    final evidences = <Evidence>[];
    final links = <String>[];
    var score = 0;
    var level = VerdictLevel.safe;

    void add(
      int points,
      String code,
      String title,
      String detail, {
      EvidenceSeverity severity = EvidenceSeverity.watch,
    }) {
      score += points;
      evidences.add(
        Evidence(code: code, title: title, detail: detail, severity: severity),
      );
    }

    for (final match in _linkPattern.allMatches(value)) {
      final link = match.group(0)!;
      if (links.contains(link)) continue;
      links.add(link);
      if (links.length >= 5) break;
    }

    const urlAnalyzer = UrlAnalyzer();
    for (final link in links) {
      final result = urlAnalyzer.analyze(link);
      score += result.score;
      if (result.level.rank > level.rank) level = result.level;
      for (final evidence in result.evidences) {
        if (evidence.severity == EvidenceSeverity.note) continue;
        evidences.add(evidence);
      }
    }

    final urgentHit = _urgency.firstWhere(
      lower.contains,
      orElse: () => '',
    );
    if (urgentHit.isNotEmpty) {
      add(
        14,
        'urgency',
        'Menuntut keputusan cepat',
        'Kata "$urgentHit" dipakai untuk membuat kamu bertindak sebelum sempat memeriksa.',
      );
    }

    final secretHit = _secretRequest.firstWhere(
      lower.contains,
      orElse: () => '',
    );
    if (secretHit.isNotEmpty) {
      add(
        35,
        'secret-request',
        'Meminta kode rahasia',
        'Kode "$secretHit" tidak boleh diberikan ke siapa pun, termasuk yang mengaku pihak resmi.',
        severity: EvidenceSeverity.risk,
      );
      if (level.rank < VerdictLevel.danger.rank) level = VerdictLevel.danger;
    }

    final moneyHit = _money.firstWhere(lower.contains, orElse: () => '');
    if (moneyHit.isNotEmpty) {
      add(
        18,
        'money-request',
        'Menyangkut uang atau rekening',
        'Permintaan "$moneyHit" lewat chat perlu dipastikan lewat kanal resmi.',
      );
    }

    final prizeHit = _prize.firstWhere(lower.contains, orElse: () => '');
    if (prizeHit.isNotEmpty) {
      add(
        16,
        'prize-lure',
        'Menawarkan hadiah',
        'Kata "$prizeHit" sering membuka jalan ke permintaan data atau biaya admin.',
      );
    }

    final apkHit = _apk.firstWhere(lower.contains, orElse: () => '');
    if (apkHit.isNotEmpty) {
      add(
        40,
        'apk-offer',
        'Menyuruh memasang aplikasi',
        'Aplikasi dari luar Play Store bisa meminta izin berbahaya tanpa kamu sadari.',
        severity: EvidenceSeverity.risk,
      );
    }

    final secrecyHit = _secrecy.firstWhere(lower.contains, orElse: () => '');
    if (secrecyHit.isNotEmpty) {
      add(
        30,
        'secrecy',
        'Meminta kamu diam',
        'Permintaan "$secrecyHit" adalah tanda kuat penipuan yang sedang berjalan.',
        severity: EvidenceSeverity.risk,
      );
    }

    if (evidences.isEmpty) {
      add(
        0,
        'clean-message',
        'Tidak ada pola yang menonjol',
        'Tetap cocokkan pengirimnya lewat kanal resmi sebelum membalas.',
        severity: EvidenceSeverity.note,
      );
    }

    final clamped = score.clamp(0, 100);
    return AnalysisResult(
      level: level.rank > verdictFromScore(clamped).rank
          ? level
          : verdictFromScore(clamped),
      score: clamped,
      evidences: evidences,
      links: links,
    );
  }
}
