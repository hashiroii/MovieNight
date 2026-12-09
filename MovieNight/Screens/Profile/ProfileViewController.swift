import UIKit

final class ProfileViewController: UIViewController {

    @IBOutlet private weak var greetingLabel: UILabel!
    @IBOutlet private weak var bioLabel: UILabel!
    @IBOutlet private weak var reviewsCountLabel: UILabel!
    @IBOutlet private weak var averageLabel: UILabel!
    @IBOutlet private weak var rewatchLabel: UILabel!
    @IBOutlet private weak var collectionView: UICollectionView!
    @IBOutlet private weak var emptyLabel: UILabel!

    private let reviewStore: ReviewStoring = UserDefaultsReviewStore()
    private let profileStore: ProfileStoring = UserDefaultsProfileStore()
    private var reviews: [Review] = []
    private var profile = Profile.placeholder

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        collectionView.dataSource = self
        collectionView.delegate = self
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reload()
    }

    // MARK: - Actions

    @IBAction private func editProfileTapped(_ sender: UIButton) {
        let modal = EditProfileViewController.makeModal(profile: profile, delegate: self)
        present(modal, animated: true)
    }

    // MARK: - Data

    private func reload() {
        reviews = reviewStore.loadReviews()
        profile = profileStore.loadProfile()
        showProfile()
        showStats()
        emptyLabel.isHidden = !reviews.isEmpty
        collectionView.reloadData()
    }

    private func showProfile() {
        greetingLabel.text = "Hi, \(profile.name)"
        bioLabel.text = profile.bio.isEmpty ? "@\(profile.username)" : "@\(profile.username) · \(profile.bio)"
    }

    private func showStats() {
        reviewsCountLabel.text = "\(reviews.count)"
        if reviews.isEmpty {
            averageLabel.text = "-"
        } else {
            let total = reviews.reduce(0) { $0 + $1.rating.rawValue }
            averageLabel.text = String(format: "%.1f", Double(total) / Double(reviews.count))
        }
        rewatchLabel.text = "\(reviews.filter { $0.wouldWatchAgain }.count)"
    }
}

// MARK: - UICollectionViewDataSource
extension ProfileViewController: UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        reviews.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ReviewCell", for: indexPath) as! ReviewCell
        cell.configure(with: reviews[indexPath.item])
        return cell
    }
}

// MARK: - UICollectionViewDelegate
extension ProfileViewController: UICollectionViewDelegate {

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let review = reviews[indexPath.item]
        let storyboard = UIStoryboard(name: "ReviewDetail", bundle: nil)
        let detailVC = storyboard.instantiateViewController(identifier: "ReviewDetailViewController") { coder in
            ReviewDetailViewController(coder: coder, review: review)
        }
        navigationController?.pushViewController(detailVC, animated: true)
    }
}

// MARK: - EditProfileDelegate
extension ProfileViewController: EditProfileDelegate {

    func editProfileViewController(_ controller: EditProfileViewController, didSave profile: Profile) {
        profileStore.save(profile)
        self.profile = profile
        showProfile()
        dismiss(animated: true)
    }

    func editProfileViewControllerDidCancel(_ controller: EditProfileViewController) {
        dismiss(animated: true)
    }
}
