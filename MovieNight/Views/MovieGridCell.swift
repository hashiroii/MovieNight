import UIKit

final class MovieGridCell: UICollectionViewCell {

    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var metaLabel: UILabel!

    private let imageLoader: ImageLoading = KingfisherImageLoader()

    override func prepareForReuse() {
        super.prepareForReuse()
        imageLoader.cancelLoad(on: posterImageView)
    }

    func configure(with movie: Movie) {
        titleLabel.text = movie.title
        metaLabel.text = "\(movie.year) · \(movie.ratingText)"
        imageLoader.load(movie.posterURL, into: posterImageView)
    }
}
