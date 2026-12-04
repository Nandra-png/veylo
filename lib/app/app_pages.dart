import 'package:get/get.dart';

import '../features/guide/guide_page.dart';
import '../features/hold/hold_page.dart';
import '../features/home/home_page.dart';
import '../features/lens/lens_page.dart';
import '../features/onboarding/onboarding_page.dart';
import '../features/response/response_page.dart';
import '../features/result/result_page.dart';
import '../features/settings/settings_page.dart';
import '../features/shield/shield_page.dart';
import '../features/history/history_page.dart';
import 'routes.dart';

abstract final class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage(name: Routes.onboarding, page: () => const OnboardingPage()),
    GetPage(name: Routes.home, page: () => const HomePage()),
    GetPage(name: Routes.lens, page: () => const LensPage()),
    GetPage(name: Routes.response, page: () => const ResponsePage()),
    GetPage(name: Routes.result, page: () => const ResultPage()),
    GetPage(name: Routes.hold, page: () => const HoldPage()),
    GetPage(name: Routes.guide, page: () => const GuidePage()),
    GetPage(name: Routes.settings, page: () => const SettingsPage()),
    GetPage(name: Routes.shield, page: () => const ShieldPage()),
    GetPage(name: Routes.history, page: () => const HistoryPage()),
  ];
}
