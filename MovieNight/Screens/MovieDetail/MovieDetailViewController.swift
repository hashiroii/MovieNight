import UIKit

final class MovieDetailViewController: UIViewController {
    
    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var metaLabel: UILabel!
    @IBOutlet private weak var overviewLabel: UILabel!
    @IBOutlet private weak var yourReviewLabel: UILabel!
    
    private let movie: Movie
    private let imageLoader: ImageLoading = KingfisherImageLoader()
    private let roomStore: RoomStoring = UserDefaultsRoomStore()
    private let reviewStore: ReviewStoring = UserDefaultsReviewStore()
    
    // MARK: - Lifecycle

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
        if let review = reviewStore.review(forMovieID: movie.id) {
            show(review)
        }
    }

    // MARK: - Actions

    @IBAction private func reviewButtonTapped(_ sender: UIButton) {
        let movie = movie
        let storyboard = UIStoryboard(name: "AddReview", bundle: nil)
        let addReviewVC = storyboard.instantiateViewController(identifier: "AddReviewViewController") { coder in
            AddReviewViewController(coder: coder, movie: movie)
        }
        addReviewVC.onSave = { [weak self] review in
            self?.reviewStore.save(review)
            self?.show(review)
        }
        present(addReviewVC, animated: true)
    }

    private func show(_ review: Review) {
        yourReviewLabel.text = "Your review: \(review.rating.emoji)"
        yourReviewLabel.isHidden = false
    }

    @IBAction private func addToRoomTapped(_ sender: UIButton) {
        let modal = CreateRoomViewController.makeModal(movieTitle: movie.title, delegate: self)
        present(modal, animated: true)
    }
}

// MARK: - RoomCreationDelegate
extension MovieDetailViewController: RoomCreationDelegate {

    func createRoomViewController(_ controller: CreateRoomViewController, didCreate room: Room) {
        roomStore.add(room)
        dismiss(animated: true) { [weak self] in
            self?.showRoomCreated(room)
        }
    }

    private func showRoomCreated(_ room: Room) {
        let alert = UIAlertController(title: "Room created",
                                      message: "\"\(room.name)\" is waiting for you in the Rooms tab.",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
