import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:native_face_detector/native_face_detector.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('native_face_detector');

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('countFaces returns face count from platform channel', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          if (methodCall.method == 'countFaces') {
            return 2;
          }
          return null;
        });

    expect(await NativeFaceDetector.countFaces('/path/to/image.jpg'), 2);
  });

  test('hasFace returns true when at least one face is detected', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          if (methodCall.method == 'countFaces') {
            return 1;
          }
          return null;
        });

    expect(await NativeFaceDetector.hasFace('/path/to/image.jpg'), isTrue);
  });

  test('hasFace returns false when no faces are detected', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          if (methodCall.method == 'countFaces') {
            return 0;
          }
          return null;
        });

    expect(await NativeFaceDetector.hasFace('/path/to/image.jpg'), isFalse);
  });

  test('countFaces returns 0 on platform exception', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          throw PlatformException(code: 'ERROR', message: 'Failed');
        });

    expect(await NativeFaceDetector.countFaces('/path/to/image.jpg'), 0);
  });
}
