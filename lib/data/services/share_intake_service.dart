import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ShareIntakeService extends GetxService {
  static const _channel = MethodChannel('veylo/share');

  final payload = RxnString();

  Future<ShareIntakeService> init() async {
    _channel.setMethodCallHandler(_onCall);
    final initial = await _channel.invokeMethod<String>('initialShared');
    if (initial != null && initial.trim().isNotEmpty) {
      payload.value = initial.trim();
    }
    return this;
  }

  Future<dynamic> _onCall(MethodCall call) async {
    if (call.method != 'shared') return null;
    final value = call.arguments;
    if (value is String && value.trim().isNotEmpty) {
      payload.value = value.trim();
    }
    return null;
  }

  String? take() {
    final value = payload.value;
    payload.value = null;
    return value;
  }
}
