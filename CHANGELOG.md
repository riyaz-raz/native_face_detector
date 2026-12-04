## 0.0.1

* Initial release with on-device face detection using built-in native APIs:
  * Android: `android.media.FaceDetector`
  * iOS: Apple `Vision` framework (`VNDetectFaceRectanglesRequest`)
* Added `NativeFaceDetector.hasFace(path)` and `NativeFaceDetector.countFaces(path)`.
