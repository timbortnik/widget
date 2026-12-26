import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meteogram_widget/services/widget_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('org.bortnik.meteogram/svg');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  group('WidgetService.isBackgroundRestricted', () {
    void answer(Object? Function(MethodCall call) handler) {
      messenger.setMockMethodCallHandler(channel, (call) async {
        expect(call.method, 'isWidgetBackgroundRestricted');
        return handler(call);
      });
    }

    test('passes the native answer through', () async {
      answer((_) => true);
      expect(await WidgetService().isBackgroundRestricted(), isTrue);

      answer((_) => false);
      expect(await WidgetService().isBackgroundRestricted(), isFalse);
    });

    test('is false when the native side returns nothing', () async {
      answer((_) => null);
      expect(await WidgetService().isBackgroundRestricted(), isFalse);
    });

    test('is false when the native call fails', () async {
      answer((_) => throw PlatformException(code: 'ERROR'));
      expect(await WidgetService().isBackgroundRestricted(), isFalse);
    });

    test('is false without a native implementation', () async {
      expect(await WidgetService().isBackgroundRestricted(), isFalse);
    });
  });

  group('WidgetService.getPlacement', () {
    void answer(Object? Function() handler) {
      messenger.setMockMethodCallHandler(channel, (call) async {
        expect(call.method, 'getWidgetPlacement');
        return handler();
      });
    }

    test('maps each native answer', () async {
      for (final placement in WidgetPlacement.values) {
        answer(() => placement.name);
        expect(await WidgetService().getPlacement(), placement);
      }
    });

    test('assumes placed when the answer is missing, unknown or fails', () async {
      answer(() => null);
      expect(await WidgetService().getPlacement(), WidgetPlacement.placed);
      answer(() => 'something else');
      expect(await WidgetService().getPlacement(), WidgetPlacement.placed);
      answer(() => throw PlatformException(code: 'ERROR'));
      expect(await WidgetService().getPlacement(), WidgetPlacement.placed);
      messenger.setMockMethodCallHandler(channel, null);
      expect(await WidgetService().getPlacement(), WidgetPlacement.placed);
    });
  });

  group('WidgetService.requestPin', () {
    test('passes the widget choice and the native answer through', () async {
      final asked = <Object?>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        expect(call.method, 'requestPinWidget');
        final weekly = (call.arguments as Map)['weekly'];
        asked.add(weekly);
        return weekly;
      });
      expect(await WidgetService().requestPin(weekly: true), isTrue);
      expect(await WidgetService().requestPin(weekly: false), isFalse);
      expect(asked, [true, false]);
    });

    test('is false when the native call fails or is missing', () async {
      messenger.setMockMethodCallHandler(
          channel, (_) async => throw PlatformException(code: 'ERROR'));
      expect(await WidgetService().requestPin(weekly: false), isFalse);
      messenger.setMockMethodCallHandler(channel, null);
      expect(await WidgetService().requestPin(weekly: false), isFalse);
    });
  });
}
