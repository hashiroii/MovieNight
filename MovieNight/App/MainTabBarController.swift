import UIKit

final class MainTabBarController: UITabBarController {

    private var splash: SplashViewController?

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        let splash = UIStoryboard(name: "Splash", bundle: nil)
            .instantiateViewController(identifier: "SplashViewController") as SplashViewController
        addChild(splash)
        splash.view.frame = view.bounds
        splash.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(splash.view)
        splash.didMove(toParent: self)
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
            self?.splash?.willMove(toParent: nil)
            self?.splash?.view.removeFromSuperview()
            self?.splash?.removeFromParent()
            self?.splash = nil
        }
    }
}
