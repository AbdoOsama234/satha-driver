import UIKit
import Flutter
import GoogleMaps   // ✅ مهم

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    // 🗺 Google Maps API Key
    GMSServices.provideAPIKey("AIzaSyBDJ5s8ORghEYD0ttmVrMgVH334Uk4tMH0")

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
