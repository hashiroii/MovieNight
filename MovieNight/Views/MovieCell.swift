import UIKit

final class MovieCell: UITableViewCell {

    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var releaseDateLabel: UILabel!
    
    private let imageLoader: ImageLoading = KingfisherImageLoader()

    override func prepareForReuse() {
        super.prepareForReuse()
        imageLoader.cancelLoad(on: posterImageView)
    }

    func configure(with movie: Movie) {
        titleLabel.text = movie.title
        releaseDateLabel.text = "\(movie.year) · Rating \(movie.ratingText)"
        imageLoader.load(movie.posterURL, into: posterImageView)
    }
}
