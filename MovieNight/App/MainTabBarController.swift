import UIKit

/// The root of the app. It covers the tabs with the logo intro once, on launch.
final class MainTabBarController: UITabBarController {

    private var splashView: SplashView?

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        let splash = SplashView(frame: view.bounds)
        splash.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(splash)
        splashView = splash
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // The first tab's screen is added after viewDidLoad, so keep the splash on top of it.
        if let splashView {
            view.bringSubviewToFront(splashView)
        }
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        splashView?.play { [weak self] in
            self?.splashView = nil
        }
    }
}
