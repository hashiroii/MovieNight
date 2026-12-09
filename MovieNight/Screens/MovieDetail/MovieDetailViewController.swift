import UIKit

final class MovieDetailViewController: UIViewController {
    
    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var metaLabel: UILabel!
    @IBOutlet private weak var overviewLabel: UILabel!
    
    private let movie: Movie
    private let imageLoader: ImageLoading = KingfisherImageLoader()
    
    init?(coder: NSCoder, movie: Movie) {
        self.movie = movie
        super.init(coder: coder)
    }

    required init?(coder: NSCoder) {
        fatalError("Use init(coder:movie:) to create MovieDetailViewController")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        titleLabel.text = movie.title
        metaLabel.text = "\(movie.year) · Rating \(movie.ratingText)"
        overviewLabel.text = movie.overview.isEmpty ? "No overview available." : movie.overview
        imageLoader.load(movie.posterURL, into: posterImageView)
    }
}
