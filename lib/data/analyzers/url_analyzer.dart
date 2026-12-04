import '../models/analysis_result.dart';
import '../models/evidence.dart';
import '../models/verdict_level.dart';

class UrlAnalyzer {
  const UrlAnalyzer();

  static const _riskyTlds = <String>{
    'tk', 'ml', 'ga', 'cf', 'gq', 'top', 'xyz', 'click', 'zip', 'mov',
    'work', 'rest', 'cam', 'sbs', 'cyou', 'icu', 'buzz', 'monster',
    'quest', 'fit', 'cfd', 'country', 'stream', 'download', 'racing',
  };

  static const _shorteners = <String>{
    'bit.ly', 'tinyurl.com', 'goo.gl', 'ow.ly', 'cutt.ly', 'rb.gy',
    'is.gd', 'shorturl.at', 'rebrand.ly', 't.ly', 'tiny.cc', 's.id',
    'bit.do', 'lnkd.in', 'trib.al', 'shorturl.gg',
  };

  static const _brandDomains = <String, List<String>>{
    'bca': ['bca.co.id', 'klikbca.com'],
    'bri': ['bri.co.id', 'brimo.id'],
    'bni': ['bni.co.id'],
    'mandiri': ['bankmandiri.co.id', 'livin.id'],
    'bsi': ['bankbsi.co.id'],
    'dana': ['dana.id'],
    'ovo': ['ovo.id'],
    'gopay': ['gojek.com', 'gopay.co.id'],
    'shopee': ['shopee.co.id'],
    'tokopedia': ['tokopedia.com'],
    'whatsapp': ['whatsapp.com', 'wa.me'],
    'instagram': ['instagram.com'],
    'facebook': ['facebook.com'],
    'telegram': ['telegram.org', 't.me'],
    'jne': ['jne.co.id'],
    'jnt': ['jnt.co.id'],
    'pln': ['pln.co.id'],
    'bpjs': ['bpjs-kesehatan.go.id'],
    'dukcapil': ['dukcapil.kemendagri.go.id'],
    'kemenkes': ['kemkes.go.id'],
    'netflix': ['netflix.com'],
    'gojek': ['gojek.com'],
  };

  static const _credentialWords = <String>[
    'login', 'signin', 'verifikasi', 'verify', 'validasi', 'konfirmasi',
    'akun', 'password', 'sandi', 'otp', 'pulihkan', 'pemulihan', 'unlock',
    'secure', 'keamanan', 'update-akun', 'rekening', 'transfer', 'hadiah',
    'undian', 'klaim', 'promo', 'cashback', 'refund', 'bantuan',
  ];

  AnalysisResult analyze(String input) {
    final raw = input.trim().replaceAll(RegExp(r'^[<"]|[>"]$'), '');
    if (raw.isEmpty) {
      return const AnalysisResult(
        level: VerdictLevel.safe,
        score: 0,
        evidences: [
          Evidence(
            code: 'empty',
            title: 'Belum ada tautan',
            detail: 'Tempel tautan yang ingin kamu periksa.',
            severity: EvidenceSeverity.note,
          ),
        ],
      );
    }

    final hasScheme =
        RegExp(r'^[a-zA-Z][a-zA-Z0-9+.\-]*://').hasMatch(raw);
    final normalized = hasScheme ? raw : 'https://$raw';
    final uri = Uri.tryParse(normalized);

    if (uri == null || uri.host.isEmpty || !uri.host.contains('.')) {
      return const AnalysisResult(
        level: VerdictLevel.safe,
        score: 0,
        evidences: [
          Evidence(
            code: 'unreadable',
            title: 'Tautan belum bisa dibaca',
            detail: 'Pastikan bentuknya seperti contoh.com atau https://contoh.com.',
            severity: EvidenceSeverity.note,
          ),
        ],
      );
    }

    final host = uri.host.toLowerCase();
    final labels = host.split('.');
    final tld = labels.last;
    final path = uri.path.toLowerCase();
    final query = uri.query.toLowerCase();
    final full = normalized.toLowerCase();
    final evidences = <Evidence>[];
    var score = 0;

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

    if (hasScheme && uri.scheme == 'http') {
      add(
        18,
        'no-tls',
        'Koneksi tanpa enkripsi',
        'Alamat ini memakai http, jadi isi halaman bisa dibaca di tengah jalan.',
      );
    }

    if (host.contains('xn--')) {
      add(
        40,
        'punycode',
        'Domain memakai kode samaran',
        'Huruf aslinya bisa menyerupai situs lain. Ketik alamatnya sendiri, jangan lewat tautan.',
        severity: EvidenceSeverity.risk,
      );
    }

    if (RegExp(r'^\d{1,3}(\.\d{1,3}){3}$').hasMatch(host)) {
      add(
        32,
        'ip-host',
        'Alamat berupa nomor IP',
        'Situs resmi hampir selalu memakai nama domain, bukan deretan angka.',
        severity: EvidenceSeverity.risk,
      );
    }

    if (uri.userInfo.isNotEmpty || raw.contains('@') && raw.indexOf('@') < raw.indexOf(host)) {
      add(
        45,
        'userinfo',
        'Alamat menyamar di depan domain',
        'Bagian sebelum tanda @ bisa menipu. Yang dibuka sebenarnya domain setelahnya.',
        severity: EvidenceSeverity.risk,
      );
    }

    if (uri.hasPort && uri.port != 80 && uri.port != 443) {
      add(
        12,
        'odd-port',
        'Port jaringan tidak biasa',
        'Situs publik biasanya berjalan di port standar 80 atau 443.',
      );
    }

    if (labels.length >= 4) {
      add(
        10,
        'deep-subdomain',
        'Subdomain bertumpuk',
        'Semakin banyak lapisan nama, semakin mudah domain asli disembunyikan.',
      );
    }

    final hyphens = host.split('-').length - 1;
    if (hyphens >= 3) {
      add(
        10,
        'hyphen-heavy',
        'Nama domain penuh tanda hubung',
        'Pola ini sering dipakai untuk meniru nama merek resmi.',
      );
    }

    if (_riskyTlds.contains(tld)) {
      add(
        26,
        'risky-tld',
        'Akhiran domain berisiko tinggi',
        'Akhiran .$tld sering dipakai kampanye phishing jangka pendek.',
      );
    }

    if (_shorteners.contains(host) || _shorteners.contains(_registrable(host))) {
      add(
        26,
        'shortener',
        'Tautan pendek menyembunyikan tujuan',
        'Kamu tidak bisa melihat ke mana tautan ini benar-benar mengarah.',
      );
    }

    final brandHit = _matchBrand(host);
    if (brandHit != null) {
      add(
        38,
        'brand-lookalike',
        'Nama merek dipakai di domain lain',
        'Domain resmi $brandHit tidak memakai alamat ini. Buka aplikasi resminya langsung.',
        severity: EvidenceSeverity.risk,
      );
    }

    final credentialHit = _credentialWords.firstWhere(
      (word) => path.contains(word) || query.contains(word) || host.contains(word),
      orElse: () => '',
    );
    if (credentialHit.isNotEmpty) {
      add(
        14,
        'credential-lure',
        'Meminta data akun',
        'Kata "$credentialHit" di alamat sering dipakai halaman palsu untuk mencuri login.',
      );
    }

    if (path.endsWith('.apk') || path.endsWith('.apks') || full.contains('.apk')) {
      add(
        45,
        'apk-link',
        'Tautan berisi berkas APK',
        'Aplikasi dari tautan chat tidak melewati pemeriksaan Play Store.',
        severity: EvidenceSeverity.risk,
      );
    }

    if (host.contains('%')) {
      add(
        30,
        'encoded-host',
        'Domain disandikan',
        'Karakter aneh di nama domain dipakai untuk mengelabui pembacaan mata.',
        severity: EvidenceSeverity.risk,
      );
    }

    if (RegExp(r'[a-z0-9]{26,}').hasMatch(path)) {
      add(
        8,
        'random-path',
        'Alamat acak panjang',
        'Halaman sekali pakai sering memakai kode acak seperti ini.',
      );
    }

    if (uri.queryParameters.length >= 6) {
      add(
        8,
        'many-params',
        'Banyak parameter pelacak',
        'Tautan membawa banyak data tambahan yang tidak kamu pilih.',
      );
    }

    final hasRedirect = uri.queryParameters.keys.any(
      (key) => const {'url', 'redirect', 'next', 'target', 'continue', 'r', 'u'}
          .contains(key.toLowerCase()),
    );
    if (hasRedirect) {
      add(
        12,
        'redirect-param',
        'Tautan meneruskan ke alamat lain',
        'Tujuan akhirnya bisa berbeda dari yang terlihat di awal.',
      );
    }

    final digits = host.replaceAll(RegExp(r'[^0-9]'), '').length;
    if (digits >= 4) {
      add(
        8,
        'digit-host',
        'Banyak angka di domain',
        'Domain resmi jarang memakai empat angka atau lebih.',
      );
    }

    if (normalized.length > 110) {
      add(
        8,
        'long-url',
        'Alamat sangat panjang',
        'Bagian penting sering ditaruh jauh di belakang agar tidak terbaca.',
      );
    }

    if (host.runes.any((rune) => rune > 127)) {
      add(
        35,
        'non-ascii',
        'Huruf non-latin di domain',
        'Huruf mirip dari alfabet lain bisa membuat domain palsu tampak asli.',
        severity: EvidenceSeverity.risk,
      );
    }

    if (RegExp(r'\.(jpg|jpeg|png|pdf|docx?|xlsx?)\.(exe|apk|scr|bat|js|vbs)$')
        .hasMatch(path)) {
      add(
        40,
        'double-extension',
        'Ekstensi berkas ganda',
        'Nama berkas menyamar sebagai gambar atau dokumen, padahal bisa dijalankan.',
        severity: EvidenceSeverity.risk,
      );
    }

    if (evidences.isEmpty) {
      add(
        0,
        'clean-pattern',
        'Tidak ada pola berbahaya yang dikenal',
        'Ini bukan jaminan situs aman. Veylo hanya membaca bentuk tautan, belum isi halaman.',
        severity: EvidenceSeverity.note,
      );
    }

    final clamped = score.clamp(0, 100);
    return AnalysisResult(
      level: verdictFromScore(clamped),
      score: clamped,
      evidences: evidences,
    );
  }

  String? _matchBrand(String host) {
    for (final entry in _brandDomains.entries) {
      if (!host.contains(entry.key)) continue;
      final allowed = entry.value.any(
        (domain) => host == domain || host.endsWith('.$domain'),
      );
      if (!allowed) return entry.key.toUpperCase();
    }
    return null;
  }

  String _registrable(String host) {
    final labels = host.split('.');
    if (labels.length <= 2) return host;
    return labels.sublist(labels.length - 2).join('.');
  }
}
