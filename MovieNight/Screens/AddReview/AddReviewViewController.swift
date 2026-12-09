import UIKit

final class AddReviewViewController: UIViewController {

    @IBOutlet private weak var posterImageView: UIImageView!
    @IBOutlet private weak var movieTitleLabel: UILabel!
    @IBOutlet private weak var movieYearLabel: UILabel!
    @IBOutlet private weak var ratingView: RatingView!
    @IBOutlet private weak var reviewTextView: UITextView!
    @IBOutlet private weak var datePicker: UIDatePicker!
    @IBOutlet private weak var watchAgainSwitch: UISwitch!
    @IBOutlet private weak var saveButton: UIButton!

    var onSave: ((Review) -> Void)?

    private let movie: Movie
    private let imageLoader: ImageLoading = KingfisherImageLoader()

    // MARK: - Lifecycle

    init?(coder: NSCoder, movie: Movie) {
        self.movie = movie
        super.init(coder: coder)
    }

    required init?(coder: NSCoder) {
        fatalError("Use init(coder:movie:) to create AddReviewViewController")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        movieTitleLabel.text = movie.title
        movieYearLabel.text = movie.year
        imageLoader.load(movie.posterURL, into: posterImageView)

        ratingView.delegate = self
        saveButton.isEnabled = false
        datePicker.maximumDate = Date()
    }

    // MARK: - Actions

    @IBAction private func cancelTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }

    @IBAction private func saveTapped(_ sender: UIButton) {
        guard let rating = Rating(rawValue: ratingView.rating) else { return }
        let review = Review(movieID: movie.id,
            movieTitle: movie.title,
            posterPath: movie.posterPath,
            rating: rating,
            text: reviewTextView.text,
            watchedDate: datePicker.date,
            wouldWatchAgain: watchAgainSwitch.isOn)
        onSave?(review)
        dismiss(animated: true)
    }
}

// MARK: - RatingViewDelegate
extension AddReviewViewController: RatingViewDelegate {

    func ratingView(_ view: RatingView, didChange rating: Int) {
        saveButton.isEnabled = true
    }
}
