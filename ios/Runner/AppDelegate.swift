import Flutter
import UIKit
import Firebase
import flutter_local_notifications
import StoreKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    GeneratedPluginRegistrant.register(with: self)
    
    FlutterLocalNotificationsPlugin.setPluginRegistrantCallback { registry in
      GeneratedPluginRegistrant.register(with: registry)
    }
    
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self
    }
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
// import Flutter
// import UIKit
// import Firebase
// import flutter_local_notifications
// @main
// @objc class AppDelegate: FlutterAppDelegate {
//   override func application(
//     _ application: UIApplication,
//     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//   ) -> Bool {
//      FirebaseApp.configure()
//      GeneratedPluginRegistrant.register(with: self)
//      FlutterLocalNotificationsPlugin.setPluginRegistrantCallback { (registry) in
//                 GeneratedPluginRegistrant.register(with: registry)
//         }

//         if #available(iOS 10.0, *) {
//            UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
//       }
//     return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//   }

// }


// import Flutter
// import UIKit
// import Firebase
// import flutter_local_notifications
// import StoreKit
// import in_app_purchase_storekit  // Add this

// @main
// @objc class AppDelegate: FlutterAppDelegate {
//   override func application(
//     _ application: UIApplication,
//     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//   ) -> Bool {
//     FirebaseApp.configure()
//     GeneratedPluginRegistrant.register(with: self)
    
//     FlutterLocalNotificationsPlugin.setPluginRegistrantCallback { registry in
//       GeneratedPluginRegistrant.register(with: registry)
//     }
    
//     if #available(iOS 10.0, *) {
//       UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
//     }
    
//     // Official IAP delegate setup
//     InAppPurchaseConnection.setDelegate(self)
    
//     return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//   }
// }

// extension AppDelegate: InAppPurchaseConnectionDelegate {
//   public func didRegisterTransactionObserver() {
//     print("✅ IAP transaction observer registered")
//   }
  
//   public func didUnregisterTransactionObserver() {
//     print("🧹 IAP transaction observer unregistered")
//   }
// }


