import 'package:flutter/foundation.dart';

import 'native_face_detector_platform_interface.dart';
import 'src/messages.g.dart';

/// An implementation of [NativeFaceDetectorPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonNativeFaceDetector extends NativeFaceDetectorPlatform {
  /// Creates a new plugin implementation instance.
  PigeonNativeFaceDetector({@visibleForTesting NativeFaceDetectorPluginApi? api})
    : _hostApi = api ?? NativeFaceDetectorPluginApi();

  final NativeFaceDetectorPluginApi _hostApi;

  @override
  Future<String?> getPlatformVersion() async {
    return _hostApi.getPlatformVersion();
  }
}
