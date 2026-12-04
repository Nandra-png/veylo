import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:veylo/data/services/share_intake_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('veylo/intake');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('reads a cold start link payload from the native channel', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'initialIntake') {
        return {'kind': 'link', 'value': '  https://evil.example/login  '};
      }
      return null;
    });

    final service = await ShareIntakeService().init();

    expect(service.payload.value, 'https://evil.example/login');
    expect(service.take(), 'https://evil.example/login');
    expect(service.payload.value, isNull);
  });

  test('accepts a shared text payload from a running app', () async {
    messenger.setMockMethodCallHandler(channel, (call) async => null);

    final service = await ShareIntakeService().init();
    await messenger.handlePlatformMessage(
      'veylo/intake',
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('intake', {'kind': 'text', 'value': 'cek ini dong'}),
      ),
      (_) {},
    );

    expect(service.payload.value, 'cek ini dong');
  });

  test('ignores an empty payload', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'initialIntake') {
        return {'kind': 'link', 'value': '   '};
      }
      return null;
    });

    final service = await ShareIntakeService().init();

    expect(service.payload.value, isNull);
  });

  test('reports browser handoff failure instead of assuming success', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'openInBrowser') return false;
      if (call.method == 'initialIntake') return null;
      return null;
    });

    final service = await ShareIntakeService().init();

    expect(await service.openInBrowser('https://example.com'), isFalse);
  });

  test('reads the link handler role from the native channel', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'isLinkHandler') return true;
      return null;
    });

    final service = await ShareIntakeService().init();

    expect(await service.isLinkHandler(), isTrue);
  });
}
