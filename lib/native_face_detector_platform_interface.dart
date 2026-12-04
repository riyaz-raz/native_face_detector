import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'native_face_detector_pigeon.dart';

abstract class NativeFaceDetectorPlatform extends PlatformInterface {
  /// Constructs a NativeFaceDetectorPlatform.
  NativeFaceDetectorPlatform() : super(token: _token);

  static final Object _token = Object();

  static NativeFaceDetectorPlatform _instance = PigeonNativeFaceDetector();

  /// The instance of [NativeFaceDetectorPlatform] to use.
  ///
  /// Defaults to [PigeonNativeFaceDetector].
  static NativeFaceDetectorPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [NativeFaceDetectorPlatform] when
  /// they register themselves.
  static set instance(NativeFaceDetectorPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
