import Flutter
import UIKit
import Vision

public class NativeFaceDetectorPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "native_face_detector", binaryMessenger: registrar.messenger())
    let instance = NativeFaceDetectorPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "countFaces":
      guard let args = call.arguments as? [String: Any],
            let path = args["path"] as? String else {
        result(0)
        return
      }
      DispatchQueue.global(qos: .userInitiated).async {
        let count = Self.detectFaces(at: path)
        DispatchQueue.main.async {
          result(count)
        }
      }
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private static func detectFaces(at path: String) -> Int {
    guard let image = UIImage(contentsOfFile: path),
          let cgImage = image.cgImage else {
      return 0
    }
    let request = VNDetectFaceRectanglesRequest()
    let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
    do {
      try handler.perform([request])
      return request.results?.count ?? 0
    } catch {
      return 0
    }
  }
}
