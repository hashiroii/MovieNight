import UIKit

final class MovieCell: UITableViewCell {

    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var releaseDateLabel: UILabel!

    private var imageTask: URLSessionDataTask?
    private var posterURL: URL?

    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        imageTask = nil
    }

    func configure(with movie: Movie) {
        titleLabel.text = movie.title
        releaseDateLabel.text = "\(movie.year) · Rating \(movie.ratingText)"
        posterImageView.image = UIImage(systemName: "film")
        posterURL = movie.posterURL
        loadPoster(from: movie.posterURL)
    }

    private func loadPoster(from url: URL?) {
        guard let url else { return }
        imageTask = URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data, let image = UIImage(data: data) else { return }
            DispatchQueue.main.async {
                guard let self, self.posterURL == url else { return }
                self.posterImageView.image = image
            }
        }
        imageTask?.resume()
    }
}
