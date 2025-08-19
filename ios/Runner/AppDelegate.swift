import UIKit
import Flutter
import AudioToolbox
import AVFoundation

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController

    let volumeChannel = FlutterMethodChannel(name: "samples.flutter.dev/volume",
                                             binaryMessenger: controller.binaryMessenger)

    volumeChannel.setMethodCallHandler { (call: FlutterMethodCall, result: FlutterResult) in
        if call.method == "getVolumeLevel" {
            let session = AVAudioSession.sharedInstance()
            do {
                try session.setActive(true)
                let volume = Int(session.outputVolume * 100)
                result(volume)
            } catch {
                result(FlutterError(code: "VOLUME_ERROR",
                                    message: error.localizedDescription,
                                    details: nil))
            }
        } else {
            result(FlutterMethodNotImplemented)
        }
    }

    let vibrationChannel = FlutterMethodChannel(name: "samples.flutter.dev/vibration",
                                               binaryMessenger: controller.binaryMessenger)

    vibrationChannel.setMethodCallHandler { (call: FlutterMethodCall, result: FlutterResult) in
        if call.method == "vibrate" {
            AudioServicesPlaySystemSound(SystemSoundID(kSystemSoundID_Vibrate))
            result(nil)
        } else {
            result(FlutterMethodNotImplemented)
        }
    }

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
