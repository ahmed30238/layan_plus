import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let controller = window?.rootViewController as! FlutterViewController
    let screenCaptureChannel = FlutterMethodChannel(
      name: "screen_capture_channel",
      binaryMessenger: controller.binaryMessenger
    )
    
    screenCaptureChannel.setMethodCallHandler { (call, result) in
      if call.method == "disableScreenCapture" {
        result(FlutterMethodNotImplemented)
      } else if call.method == "enableScreenCapture" {
        result(FlutterMethodNotImplemented)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
    
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}