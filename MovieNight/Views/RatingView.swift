import UIKit

@MainActor
protocol RatingViewDelegate: AnyObject {
    func ratingView(_ view: RatingView, didChange rating: Int)
}

final class RatingView: UIView {

    @IBOutlet private var emojiButtons: [UIButton]!

    weak var delegate: RatingViewDelegate?

    private(set) var rating = 0 {
        didSet { updateAppearance() }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        updateAppearance()
    }

    @IBAction private func emojiTapped(_ sender: UIButton) {
        rating = sender.tag
        delegate?.ratingView(self, didChange: rating)
    }

    private func updateAppearance() {
        for button in emojiButtons {
            let isSelected = button.tag == rating
            let scale: CGFloat = isSelected ? 1.3 : 1.0
            let alpha: CGFloat = (rating == 0 || isSelected) ? 1.0 : 0.4
            UIView.animate(withDuration: 0.2) {
                button.transform = CGAffineTransform(scaleX: scale, y: scale)
                button.alpha = alpha
            }
        }
    }
}
