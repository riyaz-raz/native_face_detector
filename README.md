# native_face_detector

A lightweight Flutter plugin for on-device face detection using built-in native platform APIs—no external ML packages required.

- [pub.dev](https://pub.dev/packages/native_face_detector)
- [GitHub](https://github.com/riyaz-raz/native_face_detector)

## Platform Support

| Platform | Native API |
| --- | --- |
| Android | `android.media.FaceDetector` |
| iOS | `Vision` (`VNDetectFaceRectanglesRequest`) |

## Usage

```dart
import 'package:native_face_detector/native_face_detector.dart';

// Check if at least one face is present in an image file
final bool hasFace = await NativeFaceDetector.hasFace('/path/to/image.jpg');

// Count the number of faces in an image file
final int count = await NativeFaceDetector.countFaces('/path/to/image.jpg');
```
