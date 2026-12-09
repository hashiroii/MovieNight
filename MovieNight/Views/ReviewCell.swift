import UIKit

final class ReviewCell: UICollectionViewCell {

    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var detailLabel: UILabel!

    private let imageLoader: ImageLoading = KingfisherImageLoader()

    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter
    }()

    override func prepareForReuse() {
        super.prepareForReuse()
        imageLoader.cancelLoad(on: posterImageView)
    }

    func configure(with review: Review) {
        titleLabel.text = review.movieTitle
        detailLabel.text = "\(review.rating.emoji) · \(Self.dateFormatter.string(from: review.watchedDate))"
        imageLoader.load(review.posterURL, into: posterImageView)
    }
}
