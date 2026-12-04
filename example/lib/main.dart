import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:native_face_detector/native_face_detector.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ImagePicker _picker = ImagePicker();
  String? _imagePath;
  int? _faceCount;
  bool _isCounting = false;

  Future<void> _pickImage(ImageSource source) async {
    final XFile? file = await _picker.pickImage(source: source);
    if (file == null || !mounted) return;
    setState(() {
      _imagePath = file.path;
      _faceCount = null;
    });
  }

  Future<void> _countFaces() async {
    final path = _imagePath;
    if (path == null) return;
    setState(() => _isCounting = true);
    final count = await NativeFaceDetector.countFaces(path);
    if (!mounted) return;
    setState(() {
      _faceCount = count;
      _isCounting = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Native Face Detector Example')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Camera'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Gallery'),
                  ),
                ],
              ),
              if (_imagePath != null) ...[
                const SizedBox(height: 16),
                Expanded(
                  child: Image.file(File(_imagePath!), fit: BoxFit.contain),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _isCounting ? null : _countFaces,
                  child: Text(_isCounting ? 'Counting...' : 'Count Faces'),
                ),
              ],
              if (_faceCount != null) ...[
                const SizedBox(height: 12),
                Text(
                  '$_faceCount faces found in this image',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
