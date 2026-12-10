import UIKit

final class MainTabBarController: UITabBarController {

    private var splash: SplashViewController?

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        let splash = UIStoryboard(name: "Splash", bundle: nil)
            .instantiateViewController(identifier: "SplashViewController") as SplashViewController
        // Only the splash view goes on top: a child view controller of a tab bar
        // controller gets its own (empty) slot in the tab bar.
        splash.view.frame = view.bounds
        splash.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(splash.view)
        self.splash = splash
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if let splash {
            view.bringSubviewToFront(splash.view)
        }
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        splash?.play { [weak self] in
            self?.splash?.view.removeFromSuperview()
            self?.splash = nil
        }
    }
}
