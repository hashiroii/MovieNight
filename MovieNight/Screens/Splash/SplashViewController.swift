import UIKit

final class SplashViewController: UIViewController {

    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var dotLabel: UILabel!
    @IBOutlet private weak var taglineLabel: UILabel!

    // MARK: - Animation

    func play(completion: @escaping () -> Void) {
        nameLabel.alpha = 0
        nameLabel.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
        dotLabel.alpha = 0
        dotLabel.transform = CGAffineTransform(translationX: 0, y: -60)
        taglineLabel.alpha = 0

        UIView.animate(withDuration: 0.6, delay: 0.1, usingSpringWithDamping: 0.7,
                       initialSpringVelocity: 0) {
            self.nameLabel.alpha = 1
            self.nameLabel.transform = .identity
        }
        UIView.animate(withDuration: 0.5, delay: 0.55, usingSpringWithDamping: 0.45,
                       initialSpringVelocity: 0.8) {
            self.dotLabel.alpha = 1
            self.dotLabel.transform = .identity
        }
        UIView.animate(withDuration: 0.4, delay: 0.9) {
            self.taglineLabel.alpha = 1
        }
        UIView.animate(withDuration: 0.35, delay: 1.7, options: .curveEaseIn) {
            self.view.alpha = 0
            self.view.transform = CGAffineTransform(scaleX: 1.08, y: 1.08)
        } completion: { _ in
            completion()
        }
    }
}
