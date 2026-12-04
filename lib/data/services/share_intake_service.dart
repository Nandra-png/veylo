import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ShareIntakeService extends GetxService {
  static const _channel = MethodChannel('veylo/intake');

  final payload = RxnString();

  Future<ShareIntakeService> init() async {
    _channel.setMethodCallHandler(_onCall);
    final initial = await _channel.invokeMethod<dynamic>('initialIntake');
    _store(initial);
    return this;
  }

  Future<dynamic> _onCall(MethodCall call) async {
    if (call.method == 'intake') _store(call.arguments);
    return null;
  }

  void _store(dynamic value) {
    if (value is Map) {
      final text = value['value'];
      if (text is String && text.trim().isNotEmpty) payload.value = text.trim();
    } else if (value is String && value.trim().isNotEmpty) {
      payload.value = value.trim();
    }
  }

  Future<bool> openInBrowser(String url) async {
    return await _channel.invokeMethod<bool>('openInBrowser', url) ?? false;
  }

  Future<bool> isLinkHandler() async {
    return await _channel.invokeMethod<bool>('isLinkHandler') ?? false;
  }

  Future<bool> requestHandlerRole() async {
    return await _channel.invokeMethod<bool>('requestHandlerRole') ?? false;
  }

  String? take() {
    final value = payload.value;
    payload.value = null;
    return value;
  }
}
