import 'package:flutter_test/flutter_test.dart';
import 'package:veylo/data/analyzers/text_analyzer.dart';
import 'package:veylo/data/analyzers/url_analyzer.dart';
import 'package:veylo/data/models/verdict_level.dart';

void main() {
  const url = UrlAnalyzer();
  const text = TextAnalyzer();

  group('UrlAnalyzer', () {
    test('trusted domain stays safe', () {
      final result = url.analyze('https://www.google.com/search?q=veylo');
      expect(result.level, VerdictLevel.safe);
      expect(result.evidences.any((e) => e.code == 'brand-lookalike'), isFalse);
    });

    test('shortener is flagged', () {
      final result = url.analyze('https://bit.ly/3xYzAbC');
      expect(result.level, isNot(VerdictLevel.safe));
      expect(result.evidences.any((e) => e.code == 'shortener'), isTrue);
    });

    test('risky tld raises score', () {
      final result = url.analyze('http://hadiah-pulsa.xyz/login');
      expect(result.evidences.any((e) => e.code == 'risky-tld'), isTrue);
      expect(result.score, greaterThan(0));
    });

    test('brand lookalike is caught', () {
      final result = url.analyze('https://bca-verifikasi.klik-masuk.top');
      expect(result.level, VerdictLevel.danger);
      expect(result.evidences.any((e) => e.code == 'brand-lookalike'), isTrue);
    });

    test('ip address host is flagged', () {
      final result = url.analyze('http://192.168.44.9/bayar');
      expect(result.evidences.any((e) => e.code == 'ip-host'), isTrue);
    });
  });

  group('TextAnalyzer', () {
    test('otp request becomes danger', () {
      final result = text.analyze(
        'Halo kak, ini dari bank. Kirim kode OTP yang baru masuk ke nomor kakak ya, biar transaksi tidak gagal.',
      );
      expect(result.level, VerdictLevel.danger);
      expect(result.evidences.any((e) => e.code == 'secret-request'), isTrue);
    });

    test('apk offer maps to a guide', () {
      final result = text.analyze(
        'Unduh aplikasi undangan pernikahan di bit.ly/undangan.apk lalu instal ya.',
      );
      expect(result.evidences.any((e) => e.code == 'apk-link'), isTrue);
    });

    test('neutral message stays calm', () {
      final result = text.analyze('Besok kita meeting jam 10 di kantor ya.');
      expect(result.level, VerdictLevel.safe);
    });
  });
}
