import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../data/models/scan_report.dart';
import '../../data/services/history_service.dart';
import '../../data/services/settings_service.dart';
import '../../data/services/shield_service.dart';

class HomeController extends GetxController {
  final history = Get.find<HistoryService>();
  final settings = Get.find<SettingsService>();
  final shield = Get.find<ShieldService>();

  final input = TextEditingController();
  final draft = ''.obs;
  final canCheck = false.obs;

  void onChanged(String value) {
    draft.value = value;
    canCheck.value = value.trim().length > 3;
  }

  Future<void> paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text == null || text.isEmpty) {
      Get.snackbar('Clipboard kosong', 'Salin tautan dulu, lalu tekan Tempel.');
      return;
    }
    input.text = text;
    input.selection = TextSelection.collapsed(offset: text.length);
    onChanged(text);
  }

  void clear() {
    input.clear();
    onChanged('');
  }

  void submit() {
    final value = draft.value.trim();
    if (value.length < 4) {
      Get.snackbar('Belum ada tautan', 'Tempel tautan yang ingin diperiksa.');
      return;
    }
    if (!settings.consentGiven.value) {
      Get.snackbar(
        'Butuh izinmu',
        'Centang persetujuan supaya Veylo boleh membaca tautan ini.',
      );
      return;
    }
    Get.toNamed(Routes.hold, arguments: value);
  }

  void openReport(ScanReport report) =>
      Get.toNamed(Routes.result, arguments: report);

  void openShield() => Get.toNamed(Routes.shield);

  void openLens() => Get.toNamed(Routes.lens);

  void openResponse() => Get.toNamed(Routes.response);

  void openHistory() => Get.toNamed(Routes.history);

  void openSettings() => Get.toNamed(Routes.settings);

  @override
  void onClose() {
    input.dispose();
    super.onClose();
  }
}
