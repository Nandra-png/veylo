import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../app/routes.dart';
import '../models/shield_event.dart';
import '../models/verdict_level.dart';
import 'scanner_service.dart';
import 'settings_service.dart';

class ShieldService extends GetxService with WidgetsBindingObserver {
  ShieldService(this._settings);

  final SettingsService _settings;
  final scanner = const ScannerService();

  final intercepted = <ShieldEvent>[].obs;
  final watching = false.obs;
  final lastLink = ''.obs;

  static final _linkPattern = RegExp(
    r'(https?:\/\/\S+|(?:[a-z0-9\-]+\.)+(?:com|id|net|org|xyz|top|link|click|site|online|store|app|co|me|ly|gl|tk|ml|ga|cf|gq|info|biz|shop|live|icu|buzz)(?:\/\S*)?)',
    caseSensitive: false,
  );

  Timer? _timer;
  String _lastSeen = '';
  bool _resumed = true;

  ShieldService init() {
    WidgetsBinding.instance.addObserver(this);
    if (_settings.clipboardWatch.value) start();
    return this;
  }

  void toggle(bool value) {
    _settings.setClipboardWatch(value);
    value ? start() : stop();
  }

  void start() {
    _timer?.cancel();
    watching.value = true;
    _timer = Timer.periodic(const Duration(milliseconds: 2200), (_) => _tick());
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    watching.value = false;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _resumed = state == AppLifecycleState.resumed;
  }

  Future<void> _tick() async {
    if (!_resumed || !watching.value) return;
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text == null || text.isEmpty || text.length > 400) return;
    final match = _linkPattern.firstMatch(text);
    if (match == null) return;
    final link = match.group(0)!.trim();
    if (link == _lastSeen) return;
    _lastSeen = link;
    lastLink.value = link;
    final report = scanner.scanLink(link);
    intercepted.insert(
      0,
      ShieldEvent(
        link: link,
        level: report.level,
        capturedAt: DateTime.now(),
      ),
    );
    if (intercepted.length > 20) intercepted.removeLast();
    if (report.level == VerdictLevel.danger &&
        Get.currentRoute != Routes.hold &&
        Get.currentRoute != Routes.result) {
      Get.toNamed(Routes.hold, arguments: link);
    }
  }

  Future<void> scanClipboardNow() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text == null || text.isEmpty) {
      Get.snackbar('Clipboard kosong', 'Salin tautan dulu, lalu coba lagi.');
      return;
    }
    Get.toNamed(Routes.hold, arguments: text);
  }

  @override
  void onClose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }
}
