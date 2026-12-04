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
    required this.immediate,
    required this.steps,
    required this.avoid,
    required this.reporting,
    required this.prepare,
    this.urgent = false,
  });

  final String id;
  final String letter;
  final String title;
  final String subtitle;
  final String intro;
  final String immediate;
  final List<GuideStep> steps;
  final List<String> avoid;
  final String reporting;
  final List<String> prepare;
  final bool urgent;
}

const responseGuides = <ResponseGuide>[
  ResponseGuide(
    id: 'link',
    letter: 'A',
    title: 'Saya menekan tautan mencurigakan',
    subtitle: 'Belum yakin apa yang terjadi setelah klik?',
    intro: 'Membuka halaman saja belum tentu berbahaya. Yang menentukan adalah apakah kamu mengisi data, mengunduh berkas, atau memberikan izin.',
    immediate: 'Tutup halaman. Jangan unduh apa pun, jangan beri izin, dan jangan lanjutkan percakapan.',
    urgent: true,
    prepare: [
      'Alamat halaman yang terbuka',
      'Data apa saja yang sempat diisi',
      'Waktu kejadian',
    ],
    steps: [
      GuideStep(
        'Cek kata sandi atau kode OTP',
        'Kalau kamu memasukkan kata sandi atau kode, ganti dari perangkat yang aman lalu keluar dari sesi lain.',
      ),
      GuideStep(
        'Cek berkas yang terpasang',
        'Kalau ada yang diunduh atau dipasang, periksa daftar aplikasi dan izinnya. Minta bantuan teknisi tepercaya kalau ada yang asing.',
      ),
      GuideStep(
        'Cek data pembayaran',
        'Kalau kamu mengisi data kartu, hubungi bank lewat aplikasi resmi atau nomor di kartu.',
      ),
      GuideStep(
        'Kalau tidak ada yang diisi',
        'Tutup halaman dan konfirmasi pengirim lewat kanal lain, bukan lewat pesan yang sama.',
      ),
    ],
    avoid: [
      'Jangan membuka ulang tautan untuk "cek lagi".',
      'Jangan balas pesan lanjutan atau pasang perangkat lunak yang disarankan pengirim.',
    ],
    reporting: 'Laporkan pesan ke platform. Kalau ada kata sandi, data pembayaran, atau uang yang terlibat, hubungi penyedia lewat kanal resmi yang sudah kamu verifikasi sendiri.',
  ),
  ResponseGuide(
    id: 'otp',
    letter: 'B',
    title: 'Saya membagikan OTP atau password',
    subtitle: 'Amankan akses lebih dulu.',
    intro: 'Kode dan password bekerja seperti kunci rumah. Kalau sudah keluar dari tanganmu, anggap kunci itu sudah disalin.',
    immediate: 'Dari perangkat yang aman, hubungi penyedia akun dan ganti kata sandi yang terbuka sekarang.',
    urgent: true,
    prepare: [
      'Nomor HP yang terdaftar',
      'Aplikasi resmi bank atau akunmu',
      'Waktu kejadian',
    ],
    steps: [
      GuideStep(
        'Ganti password sekarang',
        'Ganti kata sandi yang terbuka, lalu perbarui di tempat lain yang memakai kata sandi yang sama.',
      ),
      GuideStep(
        'Keluarkan sesi lain',
        'Keluar dari semua perangkat dan hapus perangkat atau aplikasi terhubung yang tidak kamu kenal.',
      ),
      GuideStep(
        'Perkuat proteksi akun',
        'Aktifkan verifikasi dua langkah terkuat yang tersedia dan periksa data pemulihan akun.',
      ),
      GuideStep(
        'Hubungi bank kalau terkait keuangan',
        'Kalau kata sandi bank atau OTP pembayaran dibagikan, telepon bank lewat aplikasi resmi atau nomor di kartu.',
      ),
    ],
    avoid: [
      'Jangan pernah memberi kode kedua kepada siapa pun yang menelepon atau berpesan.',
      'Jangan pakai tautan pemulihan akun yang dikirim kontak mencurigakan.',
    ],
    reporting: 'Gunakan proses resmi platform untuk akun yang terbobol. Hubungi bank atau layanan pembayaran langsung kalau akses keuangan mungkin terdampak.',
  ),
  ResponseGuide(
    id: 'money',
    letter: 'C',
    title: 'Saya sudah transfer uang',
    subtitle: 'Hubungi penyedia pembayaran secepatnya.',
    intro: 'Rekening penerima masih bisa ditahan kalau dilaporkan cepat. Kecepatan lebih penting daripada penjelasan panjang.',
    immediate: 'Telepon bank atau penyedia pembayaran lewat aplikasi resmi, kartu, atau situs terverifikasi. Tanyakan apakah transfer bisa dihentikan atau dilaporkan.',
    urgent: true,
    prepare: [
      'Bukti transfer',
      'Nomor rekening penerima',
      'Nomor telepon bank di kartu',
    ],
    steps: [
      GuideStep(
        'Minta nomor kasus',
        'Katakan transfer tersebut mungkin terkait penipuan lalu minta nomor kasus atau referensi.',
      ),
      GuideStep(
        'Hubungi penyedia penerima',
        'Kalau bank menyarankan, hubungi layanan pembayaran penerima juga.',
      ),
      GuideStep(
        'Simpan semua bukti',
        'Simpan ID transaksi, rincian penerima, kwitansi, dan riwayat pesan.',
      ),
      GuideStep(
        'Lapor lewat kanal resmi',
        'Cek dulu sumber pemerintah resmi untuk wilayahmu, lalu laporkan lewat kanal yang tertera di sana.',
      ),
    ],
    avoid: [
      'Tidak ada yang bisa menjamin uang kembali. Waspadai pihak yang meminta biaya di depan.',
      'Jangan mengirim uang lagi untuk "membuka" pengembalian atau verifikasi identitas.',
    ],
    reporting: 'Hubungi bank segera memakai kontak yang kamu verifikasi sendiri. Cara pelaporan berbeda tiap wilayah, jadi cek kanal resmi sebelum memberi data pribadi.',
  ),
  ResponseGuide(
    id: 'apk',
    letter: 'D',
    title: 'Saya memasang APK dari chat',
    subtitle: 'Periksa akses lalu amankan akun penting.',
    intro: 'Aplikasi dari luar Play Store bisa membaca SMS, menutupi layar, dan mengirim data tanpa terlihat.',
    immediate: 'Berhenti pakai aplikasi itu. Kalau kamu curiga perangkat sedang dikendalikan, putuskan jaringan sementara sambil mencari bantuan tepercaya.',
    urgent: true,
    prepare: ['Nama berkas APK', 'Daftar aplikasi terpasang'],
    steps: [
      GuideStep(
        'Periksa izin aplikasi',
        'Buka pengaturan Android dan periksa izin, akses Accessibility, serta akses admin perangkat.',
      ),
      GuideStep(
        'Cabut akses dan hapus aplikasi',
        'Cabut izin yang asing lalu uninstall aplikasinya kalau aman dilakukan.',
      ),
      GuideStep(
        'Amankan akun dari perangkat lain',
        'Pakai perangkat tepercaya lain untuk mengamankan email, bank, dan akun yang dipakai di HP itu.',
      ),
      GuideStep(
        'Periksa perangkat',
        'Jalankan pemeriksaan keamanan perangkat yang tepercaya. Cari bantuan ahli kalau aktivitas aneh masih berlanjut.',
      ),
    ],
    avoid: [
      'Jangan memasukkan kata sandi lagi di perangkat itu sampai kamu yakin aman.',
      'Reset pabrik bukan selalu langkah pertama. Lakukan dengan bimbingan ahli kalau tanda kompromi masih ada.',
    ],
    reporting: 'Laporkan pengirim ke platform. Hubungi bank lewat kanal terverifikasi kalau aplikasi keuangan atau kata sandi mungkin terbuka.',
  ),
  ResponseGuide(
    id: 'personal',
    letter: 'E',
    title: 'Saya membagikan data pribadi',
    subtitle: 'Cek apa yang keluar lalu lindungi akun terkait.',
    intro: 'NIK, nomor HP, dan alamat sering dipakai untuk mengaku sebagai pihak resmi. Yang bisa kamu lakukan adalah mempersempit celahnya.',
    immediate: 'Tulis tepatnya data apa yang kamu kirim dan kapan. Jangan unggah ke publik atau kirim ke pihak yang menawarkan bantuan tak diminta.',
    prepare: ['Jenis data yang tersebar', 'Tangkapan layar unggahan'],
    steps: [
      GuideStep(
        'Hubungi penerbit kartu atau bank',
        'Kalau data kartu atau rekening ikut keluar, hubungi penerbit lewat aplikasi resmi atau nomor terverifikasi.',
      ),
      GuideStep(
        'Amankan akun terkait',
        'Kunci akun yang memakai email, nomor HP, atau kata sandi yang sama. Periksa juga pengaturan pemulihan.',
      ),
      GuideStep(
        'Waspadai pesan lanjutan',
        'Pengirim bisa memakai data itu supaya pesannya terasa meyakinkan. Tutup dan verifikasi lewat kanal resmi.',
      ),
      GuideStep(
        'Timbang langkah perlindungan identitas',
        'Sesuaikan dengan jenis data dan aturan di wilayahmu.',
      ),
    ],
    avoid: [
      'Jangan kirim dokumen identitas atau data tambahan ke kontak yang sama.',
      'Jangan percaya penawaran "pemulihan" atau "perbaikan identitas" yang datang sendiri.',
    ],
    reporting: 'Hubungi layanan keuangan atau identitas terkait lewat kanal resmi. Aturan perlindungan identitas beda tiap wilayah, jadi verifikasi dulu.',
  ),
  ResponseGuide(
    id: 'evidence',
    letter: 'F',
    title: 'Lapor dan simpan bukti',
    subtitle: 'Simpan catatan asli sebelum memblokir atau menghapus.',
    intro: 'Bukti yang masih utuh membantu platform, bank, dan pihak berwenang memproses laporanmu. Simpan dulu, baru hapus atau blokir.',
    immediate: 'Simpan pesan dan rincian asli sebelum memblokir pengirim atau menghapus percakapan.',
    prepare: [
      'Tangkapan layar percakapan',
      'Waktu kejadian',
      'Nomor kasus jika sudah ada',
    ],
    steps: [
      GuideStep(
        'Ambil tangkapan layar lengkap',
        'Sertakan isi pesan, profil pengirim, tanggal, dan konteksnya.',
      ),
      GuideStep(
        'Catat rincian penting',
        'Tulis tautan, nomor telepon, email, rekening tujuan, dan ID transaksi.',
      ),
      GuideStep(
        'Buat linimasa singkat',
        'Catat urutan kejadian selagi ingatan masih segar.',
      ),
      GuideStep(
        'Hubungi kanal resmi',
        'Lapor ke platform, bank, atau penyedia terkait lalu simpan nomor kasusnya.',
      ),
    ],
    avoid: [
      'Jangan mengubah berkas asli atau menyebarkan data pribadi ke publik.',
      'Jangan pakai nomor kontak atau tautan pelaporan yang diberikan pelaku.',
    ],
    reporting: 'Lapor ke platform dan otoritas resmi di wilayahmu. Verifikasi alamat dan nomor pelaporan lewat sumber pemerintah tepercaya.',
  ),
];
