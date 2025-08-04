//import Flutter
//import UIKit
//import GoogleMaps
//import Firebase
//
//@main
//@objc class AppDelegate: FlutterAppDelegate {
//  override func application(
//    _ application: UIApplication,
//    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//  ) -> Bool {
//        if #available(iOS 10.0, *) {
//           UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
//         }
//
//    GMSServices.provideAPIKey("AIzaSyDQ2DCe8qS4qVCkMtRZRnZZ_TF2qq1HSvs")
//    GeneratedPluginRegistrant.register(with: self)
//    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//  }
//}

import Flutter
import UIKit
import GoogleMaps
import Firebase

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    }

    FirebaseApp.configure() // ✅ ADD THIS LINE

    GMSServices.provideAPIKey("AIzaSyDQ2DCe8qS4qVCkMtRZRnZZ_TF2qq1HSvs")
    GeneratedPluginRegistrant.register(with: self)

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
