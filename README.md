# native_face_detector

A lightweight Flutter plugin for on-device face detection using built-in native platform APIs—no external ML packages required.

## Why `native_face_detector`?

- **Tiny App Footprint** — Skip bloated 10–30 MB ML SDKs and model files. Uses what Android and iOS already ship.
- **Zero Setup, Zero Dependencies** — No API keys, no model downloads, no extra Gradle/CocoaPods bloat. Just install and call.
- **100% Private & Offline** — Images never leave the user's device, making it ideal for privacy-first apps.
- **Fast Native Performance** — Runs directly on platform-native vision/media APIs off the main UI thread.
- **2-Line Integration** — Detect or count faces in any image file with `NativeFaceDetector.hasFace(path)` or `NativeFaceDetector.countFaces(path)`.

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
