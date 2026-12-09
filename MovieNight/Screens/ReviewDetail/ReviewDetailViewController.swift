import UIKit

final class ReviewDetailViewController: UIViewController {

    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var metaLabel: UILabel!
    @IBOutlet private weak var reviewTextLabel: UILabel!

    private let review: Review
    private let reviewStore: ReviewStoring = UserDefaultsReviewStore()
    private let imageLoader: ImageLoading = KingfisherImageLoader()

    // MARK: - Lifecycle

    init?(coder: NSCoder, review: Review) {
        self.review = review
        super.init(coder: coder)
    }

    required init?(coder: NSCoder) {
        fatalError("Use init(coder:review:) to create ReviewDetailViewController")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        titleLabel.text = review.movieTitle
        metaLabel.text = metaText()
        reviewTextLabel.text = review.text.isEmpty ? "No written review." : review.text
        imageLoader.load(review.posterURL, into: posterImageView)
    }

    // MARK: - Actions

    @IBAction private func shareTapped(_ sender: UIButton) {
        let message = "I rated \(review.movieTitle) \(review.rating.emoji) (\(review.rating.rawValue)/5)\n\(review.text)"
        let activityVC = UIActivityViewController(activityItems: [message], applicationActivities: nil)
        activityVC.popoverPresentationController?.sourceView = sender
        present(activityVC, animated: true)
    }

    @IBAction private func deleteTapped(_ sender: UIButton) {
        let alert = UIAlertController(title: "Delete review?",
                                      message: "This can't be undone.",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { [weak self] _ in
            guard let self else { return }
            self.reviewStore.delete(self.review)
            self.navigationController?.popViewController(animated: true)
        })
        present(alert, animated: true)
    }

    // MARK: - Helpers

    private func metaText() -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        var parts = ["\(review.rating.emoji) \(review.rating.rawValue)/5",
                     "Watched \(formatter.string(from: review.watchedDate))"]
        if review.wouldWatchAgain {
            parts.append("Would watch again")
        }
        return parts.joined(separator: " · ")
    }
}
