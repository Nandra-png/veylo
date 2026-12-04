import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../data/models/scan_report.dart';
import '../../data/services/history_service.dart';
import '../../data/services/settings_service.dart';
import '../../data/services/share_intake_service.dart';
import '../../data/services/shield_service.dart';
import '../shell/shell_controller.dart';

class HomeController extends GetxController {
  final history = Get.find<HistoryService>();
  final settings = Get.find<SettingsService>();
  final shield = Get.find<ShieldService>();
  final share = Get.find<ShareIntakeService>();

  final input = TextEditingController();
  final draft = ''.obs;
  final canCheck = false.obs;
  final fromShare = false.obs;

  @override
  void onInit() {
    super.onInit();
    ever(share.payload, (value) {
      if (value != null) _applyShared();
    });
  }

  void _applyShared() {
    final text = share.take();
    if (text == null) return;
    input.text = text;
    input.selection = TextSelection.collapsed(offset: text.length);
    onChanged(text);
    fromShare.value = true;
    if (!settings.linkProtection.value) {
      Get.snackbar(
        'Perlindungan link mati',
        'Nyalakan cek tautan di Pengaturan untuk memeriksa otomatis.',
      );
      return;
    }
    if (!settings.consentGiven.value) {
      Get.snackbar(
        'Tautan diterima',
        'Aktifkan persetujuan pemeriksaan lokal dulu di Pengaturan.',
      );
      return;
    }
    Get.toNamed(Routes.hold, arguments: text);
  }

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

  Future<void> setLinkProtection(bool value) async {
    await settings.setLinkProtection(value);
    if (!value) shield.stop();
  }

  Future<void> setClipboardWatch(bool value) async {
    await settings.setClipboardWatch(value);
    shield.toggle(value);
  }

  void openShield() => Get.toNamed(Routes.shield);

  void openLens() => Get.find<ShellController>().setIndex(1);

  void openResponse() => Get.find<ShellController>().setIndex(2);

  void openHistory() => Get.toNamed(Routes.history);

  void openSettings() => Get.toNamed(Routes.settings);

  @override
  void onClose() {
    input.dispose();
    super.onClose();
  }
}
