import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../core/utils/relative_time.dart';
import '../../data/content/guide_lookup.dart';
import '../../data/models/scan_report.dart';
import '../../data/services/history_service.dart';
import '../../data/services/share_intake_service.dart';
import '../shell/shell_page.dart';

class ResultController extends GetxController {
  ResultController(this.report);

  final ScanReport report;
  final history = Get.find<HistoryService>();
  final intake = Get.find<ShareIntakeService>();

  String get targetLabel => report.kind == ScanKind.link
      ? hostOf(report.target)
      : report.displayTarget;

  String get guideId {
    final codes = report.evidences.map((item) => item.code).toSet();
    if (codes.contains('apk-link') ||
        codes.contains('apk-offer') ||
        codes.contains('double-extension')) {
      return 'apk';
    }
    if (codes.contains('secret-request')) return 'otp';
    if (codes.contains('money-request')) return 'money';
    return 'link';
  }

  bool get isLink => report.kind == ScanKind.link;

  Future<void> copyTarget() async {
    await Clipboard.setData(ClipboardData(text: report.target));
    Get.snackbar('Disalin', 'Tautan disalin tanpa dibuka.');
  }

  Future<void> openTarget() async {
    if (!isLink) return;
    final ok = await intake.openInBrowser(report.target);
    if (!ok) {
      Get.snackbar(
        'Gagal membuka',
        'Tidak ada browser yang bisa menerima tautan ini.',
      );
    }
  }

  void openGuide() {
    Get.toNamed(Routes.guide, arguments: guideById(guideId));
  }

  void openResponse() {
    Get.offAll(
      () => const ShellPage(initialIndex: 2),
      transition: Transition.fade,
    );
  }

  Future<void> removeFromHistory() async {
    await history.remove(report.id);
    Get.back();
  }
}
