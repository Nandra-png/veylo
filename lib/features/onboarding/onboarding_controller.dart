import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../data/services/settings_service.dart';

class OnboardingController extends GetxController {
  final page = 0.obs;
  final pageController = PageController();

  static const total = 3;

  bool get isLast => page.value == total - 1;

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

  Future<void> finish() async {
    await Get.find<SettingsService>().completeOnboarding();
    Get.offAllNamed(Routes.home);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
