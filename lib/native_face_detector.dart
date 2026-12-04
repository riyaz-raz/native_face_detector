import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class NativeFaceDetector {
  static const MethodChannel _channel = MethodChannel('native_face_detector');

  /// Returns `true` if at least one face is detected in the image at [path].
  static Future<bool> hasFace(String path) async {
    return (await countFaces(path)) > 0;
  }

  /// Returns the number of faces detected in the image at [path].
  static Future<int> countFaces(String path) async {
    try {
      final count = await _channel.invokeMethod<int>('countFaces', {
        'path': path,
      });
      return count ?? 0;
    } catch (e) {
      debugPrint('NativeFaceDetector.countFaces error: $e');
      return 0;
    }
  }
}
