import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
    var flutterEngine = FlutterEngine(name: "mobile_car_wash")

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        flutterEngine.run()
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
