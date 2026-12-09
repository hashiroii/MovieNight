import UIKit

final class ReviewCell: UICollectionViewCell {

    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var detailLabel: UILabel!

    private let imageLoader: ImageLoading = KingfisherImageLoader()

    override func prepareForReuse() {
        super.prepareForReuse()
        imageLoader.cancelLoad(on: posterImageView)
    }

    func configure(with review: Review) {
        titleLabel.text = review.movieTitle
        detailLabel.text = "\(review.rating.emoji) · \(review.watchedDateText)"
        imageLoader.load(review.posterURL, into: posterImageView)
    }
}
