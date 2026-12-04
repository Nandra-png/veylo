import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

import '../../app/routes.dart';
import '../../data/services/history_service.dart';
import '../../data/services/scanner_service.dart';

class LensController extends GetxController {
  final text = TextEditingController();
  final draft = ''.obs;
  final busy = false.obs;
  final imagePath = RxnString();
  final stage = ''.obs;

  final _picker = ImagePicker();

  bool get hasImage => imagePath.value != null;

  void onChanged(String value) => draft.value = value;

  Future<void> pickImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 92,
      maxWidth: 2048,
    );
    if (picked == null) return;
    imagePath.value = picked.path;
    await _runOcr(picked.path);
  }

  Future<void> _runOcr(String path) async {
    busy.value = true;
    stage.value = 'Membaca teks dari gambar';
    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final input = InputImage.fromFilePath(path);
      final recognized = await recognizer.processImage(input);
      if (recognized.text.trim().isEmpty) {
        Get.snackbar(
          'Teks tidak terbaca',
          'Coba gambar yang lebih terang atau tempel pesannya langsung.',
        );
        return;
      }
      text.text = recognized.text.trim();
      onChanged(text.text);
      stage.value = 'Teks siap diperiksa';
    } catch (error) {
      Get.snackbar('Gagal membaca gambar', 'Tempel pesan secara manual saja.');
      stage.value = '';
    } finally {
      await recognizer.close();
      busy.value = false;
    }
  }

  Future<void> pasteMessage() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final value = data?.text?.trim();
    if (value == null || value.isEmpty) {
      Get.snackbar('Clipboard kosong', 'Salin isi pesan dulu, lalu tekan Tempel.');
      return;
    }
    text.text = value;
    onChanged(value);
  }

  void clear() {
    text.clear();
    onChanged('');
    imagePath.value = null;
    stage.value = '';
  }

  void analyze() {
    final value = draft.value.trim();
    if (value.length < 4) {
      Get.snackbar('Belum ada isi', 'Tambahkan pesan atau tangkapan layar dulu.');
      return;
    }
    final scanner = Get.find<ScannerService>();
    final report = hasImage
        ? scanner.scanImageText(value, sourceLabel: 'Tangkapan layar')
        : scanner.scanMessage(value, sourceLabel: 'Teks ditempel');
    Get.find<HistoryService>().add(report);
    Get.toNamed(Routes.result, arguments: report);
  }

  @override
  void onClose() {
    text.dispose();
    super.onClose();
  }
}
