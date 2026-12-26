import UIKit
import WebKit
class VC: UIViewController {
  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .black
    let w = WKWebView(frame: view.bounds)
    w.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    w.scrollView.contentInsetAdjustmentBehavior = .never
    view.addSubview(w)
    let u = Bundle.main.url(forResource: "index", withExtension: "html")!
    w.loadFileURL(u, allowingReadAccessTo: u)
  }
  override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }
}
class App: UIResponder, UIApplicationDelegate {
  var window: UIWindow?
  func application(_ a: UIApplication, didFinishLaunchingWithOptions o: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
    window = UIWindow(frame: UIScreen.main.bounds)
    window?.rootViewController = VC()
    window?.makeKeyAndVisible()
    return true
  }
}
UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, NSStringFromClass(App.self))
