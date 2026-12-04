import 'dart:async';

import 'package:get/get.dart';

import '../../app/routes.dart';
import '../../data/models/scan_report.dart';
import '../../data/services/history_service.dart';
import '../../data/services/scanner_service.dart';

class HoldController extends GetxController {
  HoldController(this.target);

  final String target;

  static const steps = <String>[
    'Membaca domain',
    'Mencocokkan pola',
    'Menyusun vonis',
  ];

  final stage = 0.obs;
  final report = Rxn<ScanReport>();
  Timer? _timer;
  var _active = true;

  bool get isMessage => target.trim().contains(' ');

  @override
  void onInit() {
    super.onInit();
    _run();
  }

  Future<void> _run() async {
    final token = target;
    await Future<void>.delayed(const Duration(milliseconds: 260));
    if (!_active || isClosed) return;

    final scanner = Get.find<ScannerService>();
    final built = isMessage
        ? scanner.scanMessage(token)
        : scanner.scanLink(token);

    for (var index = 0; index < steps.length; index++) {
      await Future<void>.delayed(const Duration(milliseconds: 420));
      if (!_active || isClosed) return;
      stage.value = index + 1;
    }

    report.value = built;
    await Get.find<HistoryService>().add(built);
    await Future<void>.delayed(const Duration(milliseconds: 280));
    if (!_active || isClosed || Get.currentRoute != Routes.hold) return;
    Get.offNamed(Routes.result, arguments: built);
  }

  void cancel() {
    _active = false;
    if (Get.currentRoute == Routes.hold) Get.back();
  }

  @override
  void onClose() {
    _active = false;
    _timer?.cancel();
    super.onClose();
  }
}
