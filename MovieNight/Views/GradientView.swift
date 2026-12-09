import UIKit

/// A view whose own layer is a gradient, so the gradient resizes together with Auto Layout.
final class GradientView: UIView {

    override class var layerClass: AnyClass {
        CAGradientLayer.self
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        guard let gradient = layer as? CAGradientLayer else { return }
        // The wine colors of the "Group Watch" banner in our Figma.
        gradient.colors = [
            UIColor(red: 0.42, green: 0.07, blue: 0.20, alpha: 1).cgColor,
            UIColor(red: 0.61, green: 0.23, blue: 0.38, alpha: 1).cgColor,
            UIColor(red: 0.48, green: 0.12, blue: 0.26, alpha: 1).cgColor
        ]
        gradient.locations = [0, 0.55, 1]
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 1)
    }
}
