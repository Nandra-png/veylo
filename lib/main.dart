import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/app.dart';
import 'app/routes.dart';
import 'data/analyzers/text_analyzer.dart';
import 'data/analyzers/url_analyzer.dart';
import 'data/services/history_service.dart';
import 'data/services/scanner_service.dart';
import 'data/services/settings_service.dart';
import 'data/services/share_intake_service.dart';
import 'data/services/shield_service.dart';
import 'data/services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = await StorageService().init();
  Get.put(storage, permanent: true);

  final settings = await SettingsService(storage).init();
  Get.put(settings, permanent: true);

  final history = await HistoryService(storage).init();
  Get.put(history, permanent: true);

  Get.put(const UrlAnalyzer(), permanent: true);
  Get.put(const TextAnalyzer(), permanent: true);
  Get.put(const ScannerService(), permanent: true);
  Get.put(ShieldService(settings).init(), permanent: true);

  final share = await ShareIntakeService().init();
  Get.put(share, permanent: true);

  runApp(
    VeyloApp(
      initialRoute: settings.onboardingDone.value
          ? Routes.home
          : Routes.onboarding,
    ),
  );

  ever(share.payload, (value) {
    if (value == null || !settings.onboardingDone.value) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (Get.context == null) return;
      final text = share.take();
      if (text == null) return;
      if (Get.currentRoute == Routes.hold) {
        Get.offNamed(Routes.hold, arguments: text);
      } else {
        Get.toNamed(Routes.hold, arguments: text);
      }
    });
  });
}
