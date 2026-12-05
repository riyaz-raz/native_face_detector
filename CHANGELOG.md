## 0.0.2

* Updated example app with `image_picker` (camera & gallery) and required Android/iOS permissions.
* Updated package metadata, `README.md`, and `LICENSE` for `pub.dev`.

## 0.0.1

* Initial release with on-device face detection using built-in native APIs:
  * Android: `android.media.FaceDetector`
  * iOS: Apple `Vision` framework (`VNDetectFaceRectanglesRequest`)
* Added `NativeFaceDetector.hasFace(path)` and `NativeFaceDetector.countFaces(path)`.
