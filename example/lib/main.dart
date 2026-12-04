import 'package:material_ui/material_ui.dart';

import 'dart:async';

import 'package:flutter/services.dart';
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
  int _faceCount = 0;

  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlatformState() async {
    int faceCount;
    try {
      faceCount = await NativeFaceDetector.countFaces('');
    } on PlatformException {
      faceCount = 0;
    }

    if (!mounted) return;

    setState(() {
      _faceCount = faceCount;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Native Face Detector Example')),
        body: Center(child: Text('Detected faces: $_faceCount\n')),
      ),
    );
  }
}
