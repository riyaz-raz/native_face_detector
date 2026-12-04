import 'package:flutter_test/flutter_test.dart';
import 'package:native_face_detector/native_face_detector.dart';
import 'package:native_face_detector/native_face_detector_pigeon.dart';
import 'package:native_face_detector/native_face_detector_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockNativeFaceDetectorPlatform
    with MockPlatformInterfaceMixin
    implements NativeFaceDetectorPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final initialPlatform = NativeFaceDetectorPlatform.instance;

  test('PigeonNativeFaceDetector is the default instance', () {
    expect(initialPlatform, isInstanceOf<PigeonNativeFaceDetector>());
  });

  test('getPlatformVersion', () async {
    NativeFaceDetector nativeFaceDetectorPlugin = NativeFaceDetector();
    MockNativeFaceDetectorPlatform fakePlatform = MockNativeFaceDetectorPlatform();
    NativeFaceDetectorPlatform.instance = fakePlatform;

    expect(await nativeFaceDetectorPlugin.getPlatformVersion(), '42');
  });
}
