import UIKit

/// The logo intro on a black screen when the app opens, like the "BeReal." intro:
/// the name appears, the pink dot drops in, then the whole view fades away.
final class SplashView: UIView {

    private let nameLabel = UILabel()
    private let dotLabel = UILabel()
    private let taglineLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setUpViews()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setUpViews()
    }

    // MARK: - Animation

    func play(completion: @escaping () -> Void) {
        nameLabel.alpha = 0
        nameLabel.transform = CGAffineTransform(scaleX: 0.85, y: 0.85)
        dotLabel.alpha = 0
        dotLabel.transform = CGAffineTransform(translationX: 0, y: -60)
        taglineLabel.alpha = 0

        // 1. The name grows in.
        UIView.animate(withDuration: 0.6, delay: 0.1, usingSpringWithDamping: 0.7,
                       initialSpringVelocity: 0) {
            self.nameLabel.alpha = 1
            self.nameLabel.transform = .identity
        }
        // 2. The pink dot drops in and bounces.
        UIView.animate(withDuration: 0.5, delay: 0.55, usingSpringWithDamping: 0.45,
                       initialSpringVelocity: 0.8) {
            self.dotLabel.alpha = 1
            self.dotLabel.transform = .identity
        }
        // 3. The tagline fades in under the name.
        UIView.animate(withDuration: 0.4, delay: 0.9) {
            self.taglineLabel.alpha = 1
        }
        // 4. The splash disappears and shows the app under it.
        UIView.animate(withDuration: 0.35, delay: 1.7, options: .curveEaseIn) {
            self.alpha = 0
            self.transform = CGAffineTransform(scaleX: 1.08, y: 1.08)
        } completion: { _ in
            self.removeFromSuperview()
            completion()
        }
    }

    // MARK: - Layout

    private func setUpViews() {
        backgroundColor = .black

        nameLabel.text = "MovieNight"
        nameLabel.font = .systemFont(ofSize: 42, weight: .heavy)
        nameLabel.textColor = .white

        dotLabel.text = "."
        dotLabel.font = nameLabel.font
        dotLabel.textColor = UIColor(named: "AccentColor")

        taglineLabel.text = "Pick a movie together"
        taglineLabel.font = .systemFont(ofSize: 16, weight: .medium)
        taglineLabel.textColor = UIColor(named: "TextSecondary")

        let logoStack = UIStackView(arrangedSubviews: [nameLabel, dotLabel])
        logoStack.alignment = .lastBaseline

        let stack = UIStackView(arrangedSubviews: [logoStack, taglineLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 6
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}
