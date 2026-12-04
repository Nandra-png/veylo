import 'package:flutter/material.dart';

import '../../data/models/verdict_level.dart';
import '../design/design.dart';
import '../widgets/mascot_view.dart';

class VerdictStyle {
  const VerdictStyle({
    required this.surface,
    required this.ink,
    required this.mood,
    required this.icon,
    required this.headline,
    required this.nextStep,
  });

  final Color surface;
  final Color ink;
  final MascotMood mood;
  final IconData icon;
  final String headline;
  final String nextStep;

  static VerdictStyle of(VerdictLevel level) => switch (level) {
        VerdictLevel.safe => const VerdictStyle(
            surface: AppColors.safeSurface,
            ink: AppColors.safeInk,
            mood: MascotMood.safe,
            icon: Icons.verified_rounded,
            headline: 'Tampak aman, tetap hati-hati',
            nextStep:
                'Buka hanya kalau kamu memang menunggu tautan ini. Jangan isi data pribadi dari tautan chat.',
          ),
        VerdictLevel.caution => const VerdictStyle(
            surface: AppColors.warningSurface,
            ink: AppColors.warningInk,
            mood: MascotMood.suspicious,
            icon: Icons.help_rounded,
            headline: 'Ada yang perlu dicek',
            nextStep:
                'Jangan buka dulu. Hubungi pengirim lewat kanal lain dan pastikan alamatnya cocok dengan situs resmi.',
          ),
        VerdictLevel.danger => const VerdictStyle(
            surface: AppColors.dangerSurface,
            ink: AppColors.dangerInk,
            mood: MascotMood.danger,
            icon: Icons.gpp_bad_rounded,
            headline: 'Sebaiknya jangan dibuka',
            nextStep:
                'Hapus tautan ini. Kalau sudah terbuka, tutup halaman dan cek akun yang mungkin kamu isi.',
          ),
      };
}
