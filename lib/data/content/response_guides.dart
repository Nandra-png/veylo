class GuideStep {
  const GuideStep(this.title, this.body);

  final String title;
  final String body;
}

class ResponseGuide {
  const ResponseGuide({
    required this.id,
    required this.letter,
    required this.title,
    required this.subtitle,
    required this.intro,
    required this.steps,
    required this.prepare,
    this.urgent = false,
  });

  final String id;
  final String letter;
  final String title;
  final String subtitle;
  final String intro;
  final List<GuideStep> steps;
  final List<String> prepare;
  final bool urgent;
}

const responseGuides = <ResponseGuide>[
  ResponseGuide(
    id: 'otp',
    letter: 'A',
    title: 'Saya membagikan OTP atau password',
    subtitle: 'Ganti akses sebelum dipakai orang lain.',
    intro:
        'Kode dan password bekerja seperti kunci rumah. Kalau sudah keluar dari tanganmu, anggap kunci itu sudah disalin.',
    urgent: true,
    prepare: [
      'Nomor HP yang terdaftar',
      'Aplikasi resmi bank atau akunmu',
      'Waktu kejadian',
    ],
    steps: [
      GuideStep(
        'Ganti password sekarang',
        'Buka aplikasi resmi, bukan tautan dari chat. Ganti password lalu pilih keluar dari semua perangkat.',
      ),
      GuideStep(
        'Aktifkan verifikasi dua langkah',
        'Kalau tersedia, pakai aplikasi autentikator atau kode SMS. Jangan pakai kode yang dikirim lewat chat.',
      ),
      GuideStep(
        'Telepon bank lewat nomor di kartu',
        'Minta transaksi terakhir diperiksa dan minta kartu atau akses digital diblokir sementara.',
      ),
      GuideStep(
        'Simpan bukti',
        'Screenshot percakapan, nomor pengirim, dan jam kejadian. Bukti ini dipakai saat melapor.',
      ),
    ],
  ),
  ResponseGuide(
    id: 'money',
    letter: 'B',
    title: 'Saya sudah transfer uang',
    subtitle: 'Kejar jendela pemblokiran rekening.',
    intro:
        'Rekening penerima masih bisa ditahan kalau dilaporkan cepat. Kecepatan lebih penting daripada penjelasan panjang.',
    urgent: true,
    prepare: [
      'Bukti transfer',
      'Nomor rekening penerima',
      'Nomor telepon bank di kartu',
    ],
    steps: [
      GuideStep(
        'Telepon bank sekarang',
        'Gunakan nomor di belakang kartu atau aplikasi resmi. Katakan transfer dilakukan karena penipuan dan minta rekening tujuan ditahan.',
      ),
      GuideStep(
        'Laporkan ke kanal resmi',
        'Sampaikan ke Indonesia Anti-Scam Centre dan OJK lewat kanal resmi mereka. Sertakan bukti transfer.',
      ),
      GuideStep(
        'Buat laporan polisi',
        'Laporan resmi memudahkan bank memproses pemblokiran dan pengembalian dana.',
      ),
      GuideStep(
        'Jangan bayar biaya tambahan',
        'Pihak yang meminta biaya untuk "mengembalikan uang" adalah bagian dari penipuan yang sama.',
      ),
    ],
  ),
  ResponseGuide(
    id: 'link',
    letter: 'C',
    title: 'Saya menekan tautan mencurigakan',
    subtitle: 'Putuskan akses sebelum mengisi apa pun.',
    intro:
        'Membuka halaman saja belum tentu berbahaya. Yang menentukan adalah apakah kamu mengisi data atau memasang berkas.',
    prepare: [
      'Alamat halaman yang terbuka',
      'Data apa saja yang sempat diisi',
    ],
    steps: [
      GuideStep(
        'Tutup halaman',
        'Jangan isi formulir, jangan tekan tombol unduh, dan jangan izinkan notifikasi.',
      ),
      GuideStep(
        'Putuskan koneksi sementara',
        'Aktifkan mode pesawat kalau halaman meminta izin aneh atau terus memuat.',
      ),
      GuideStep(
        'Bersihkan data situs',
        'Di pengaturan browser, hapus cookie dan data situs untuk alamat tersebut.',
      ),
      GuideStep(
        'Periksa akun yang mungkin terbuka',
        'Kalau sempat mengisi password, langsung ganti dan keluarkan sesi lain.',
      ),
    ],
  ),
  ResponseGuide(
    id: 'apk',
    letter: 'D',
    title: 'Saya memasang APK dari chat',
    subtitle: 'Cabut izin, lalu periksa aktivitas mencurigakan.',
    intro:
        'Aplikasi dari luar Play Store bisa membaca SMS, menutupi layar, dan mengirim data tanpa terlihat.',
    urgent: true,
    prepare: [
      'Nama berkas APK',
      'Daftar aplikasi terpasang',
    ],
    steps: [
      GuideStep(
        'Aktifkan mode pesawat',
        'Ini menghentikan pengiriman data sementara tanpa menghapus bukti.',
      ),
      GuideStep(
        'Cabut izin aplikasi',
        'Masuk ke pengaturan aplikasi, cabut izin SMS, aksesibilitas, dan admin perangkat.',
      ),
      GuideStep(
        'Uninstall aplikasi',
        'Kalau tombol hapus tidak berfungsi, hapus lewat pengaturan admin perangkat.',
      ),
      GuideStep(
        'Ganti password dari perangkat lain',
        'Pakai HP atau komputer yang tidak terinfeksi. Periksa juga transaksi bank.',
      ),
    ],
  ),
  ResponseGuide(
    id: 'personal',
    letter: 'E',
    title: 'Data pribadi saya tersebar',
    subtitle: 'Batasi pemakaian data itu untuk menipu.',
    intro:
        'NIK, nomor HP, dan alamat sering dipakai untuk mengaku sebagai pihak resmi. Yang bisa kamu lakukan adalah mempersempit celahnya.',
    prepare: [
      'Jenis data yang tersebar',
      'Tangkapan layar unggahan',
    ],
    steps: [
      GuideStep(
        'Catat apa yang bocor',
        'Tulis data yang benar-benar terbuka, bukan dugaan. Ini menentukan langkah berikutnya.',
      ),
      GuideStep(
        'Minta penghapusan',
        'Hubungi pengelola situs atau platform dan minta konten dihapus. Simpan bukti permintaan.',
      ),
      GuideStep(
        'Perkuat akun utama',
        'Ganti password email dan aktifkan verifikasi dua langkah. Email adalah kunci pemulihan akun lain.',
      ),
      GuideStep(
        'Waspadai panggilan berikutnya',
        'Kalau ada yang menyebut data itu, jangan langsung percaya. Tutup telepon dan hubungi balik nomor resmi.',
      ),
    ],
  ),
  ResponseGuide(
    id: 'identity',
    letter: 'F',
    title: 'Saya mengirim foto KTP atau selfie',
    subtitle: 'Sayangi bukti, jangan sebar ulang.',
    intro:
        'Foto identitas dipakai untuk membuka pinjaman atau akun. Semakin cepat dilaporkan, semakin kecil ruang penyalahgunaannya.',
    prepare: [
      'Screenshot permintaan pengirim',
      'Waktu foto dikirim',
    ],
    steps: [
      GuideStep(
        'Hentikan pengiriman',
        'Jangan menambah foto atau video verifikasi apa pun, termasuk yang diminta lewat video call.',
      ),
      GuideStep(
        'Laporkan ke platform',
        'Laporkan akun pengirim di aplikasi chat tempat kejadian.',
      ),
      GuideStep(
        'Pantau pinjaman atas namamu',
        'Cek riwayat kredit lewat kanal resmi OJK secara berkala.',
      ),
      GuideStep(
        'Simpan semua bukti',
        'Percakapan, nomor pengirim, dan tangkapan layar akan berguna saat membuat laporan.',
      ),
    ],
  ),
];
