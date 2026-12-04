package com.example.native_face_detector

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.media.FaceDetector
import android.os.Handler
import android.os.Looper
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

class NativeFaceDetectorPlugin : FlutterPlugin, MethodCallHandler {
    private lateinit var channel: MethodChannel
    private val mainHandler = Handler(Looper.getMainLooper())

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "native_face_detector")
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "countFaces" -> {
                val path = call.argument<String>("path")
                if (path.isNullOrEmpty()) {
                    result.success(0)
                    return
                }
                Thread {
                    val count = detectFaces(path)
                    mainHandler.post { result.success(count) }
                }.start()
            }
            else -> result.notImplemented()
        }
    }

    private fun detectFaces(path: String): Int {
        return try {
            val boundsOpts = BitmapFactory.Options().apply { inJustDecodeBounds = true }
            BitmapFactory.decodeFile(path, boundsOpts)
            var sampleSize = 1
            val maxDim = maxOf(boundsOpts.outWidth, boundsOpts.outHeight)
            while (maxDim / sampleSize > 1024) {
                sampleSize *= 2
            }
            val opts = BitmapFactory.Options().apply {
                inPreferredConfig = Bitmap.Config.RGB_565
                inSampleSize = sampleSize
            }
            val bitmap = BitmapFactory.decodeFile(path, opts) ?: return 0
            val rgb565 = if (bitmap.config == Bitmap.Config.RGB_565) {
                bitmap
            } else {
                bitmap.copy(Bitmap.Config.RGB_565, false)
            }
            val maxFaces = 5
            val faces = arrayOfNulls<FaceDetector.Face>(maxFaces)
            val count = FaceDetector(rgb565.width, rgb565.height, maxFaces).findFaces(rgb565, faces)
            if (rgb565 !== bitmap) rgb565.recycle()
            bitmap.recycle()
            count
        } catch (_: Exception) {
            0
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}
