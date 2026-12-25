import UIKit
import WebKit

class Screen: UIViewController {
    override func loadView() {
        let web = WKWebView(frame: UIScreen.main.bounds)
        web.isOpaque = false
        web.backgroundColor = UIColor(red: 0.094, green: 0.102, blue: 0.125, alpha: 1)
        web.scrollView.isScrollEnabled = false
        web.scrollView.contentInsetAdjustmentBehavior = .never
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            web.loadFileURL(url, allowingReadAccessTo: url)
        }
        view = web
    }
    override var preferredScreenEdgesDeferringSystemGestures: UIRectEdge { .bottom }
    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }
}

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?
    func application(_ app: UIApplication, didFinishLaunchingWithOptions o: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        window = UIWindow(frame: UIScreen.main.bounds)
        window?.rootViewController = Screen()
        window?.makeKeyAndVisible()
        return true
    }
}
