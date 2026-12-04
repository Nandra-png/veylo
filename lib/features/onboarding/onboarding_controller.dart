import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../data/services/settings_service.dart';
import '../../data/services/share_intake_service.dart';
import 'handler_permission_sheet.dart';

class OnboardingController extends GetxController {
  final settings = Get.find<SettingsService>();
  final page = 0.obs;
  final pageController = PageController();

  static const total = 3;

  bool get isLast => page.value == total - 1;

  bool get canStart => settings.consentGiven.value;

  void onPageChanged(int index) => page.value = index;

  void next() {
    if (isLast) {
      finish();
      return;
    }
    pageController.nextPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> setLinkProtection(bool value) =>
      settings.setLinkProtection(value);

  Future<void> setClipboardWatch(bool value) =>
      settings.setClipboardWatch(value);

  Future<void> setConsent(bool value) => settings.setConsent(value);

  Future<void> finish() async {
    if (!canStart) return;
    if (settings.linkProtection.value) {
      final intake = Get.find<ShareIntakeService>();
      final handled = await intake.isLinkHandler();
      if (!handled) await askHandlerRole();
    }
    await settings.completeOnboarding();
    Get.offAllNamed(Routes.home);
  }

  Future<void> skip() async {
    await settings.setLinkProtection(false);
    await settings.setClipboardWatch(false);
    await settings.completeOnboarding();
    Get.offAllNamed(Routes.home);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
