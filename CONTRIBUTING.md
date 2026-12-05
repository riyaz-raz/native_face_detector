# Contributing to `native_face_detector`

Thank you for your interest in contributing to `native_face_detector`!

## Reporting Issues

- Check existing [issues](https://github.com/riyaz-raz/native_face_detector/issues) before opening a new one.
- Include your Flutter version (`flutter --version`), target platform (Android/iOS), device/OS version, and minimal reproduction steps.

## Development Setup

1. Fork and clone the repository:
   ```sh
   git clone https://github.com/riyaz-raz/native_face_detector.git
   cd native_face_detector
   ```
2. Install dependencies:
   ```sh
   flutter pub get
   cd example && flutter pub get
   ```
3. Run static analysis and tests before submitting changes:
   ```sh
   flutter analyze
   flutter test
   ```

## Pull Requests

- Keep changes focused and small.
- Follow standard Dart/Flutter formatting (`dart format .`).
- Update `README.md` or tests if your change affects public APIs or behavior.
- Open a pull request against `main` with a clear description of what changed and why.
