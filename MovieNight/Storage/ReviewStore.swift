import Foundation

protocol ReviewStoring {
    func loadReviews() -> [Review]
    func save(_ review: Review)
    func delete(_ review: Review)
}

extension ReviewStoring {
    func review(forMovieID id: Int) -> Review? {
        loadReviews().first { $0.movieID == id }
    }
}

struct UserDefaultsReviewStore: ReviewStoring {
    private let defaults: UserDefaults
    private let key = "reviews"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func loadReviews() -> [Review] {
        guard let data = defaults.data(forKey: key),
              let reviews = try? JSONDecoder().decode([Review].self, from: data) else {
            return []
        }
        return reviews.sorted { $0.watchedDate > $1.watchedDate }
    }

    func save(_ review: Review) {
        let others = loadReviews().filter { $0.movieID != review.movieID }
        write(others + [review])
    }

    func delete(_ review: Review) {
        write(loadReviews().filter { $0.movieID != review.movieID })
    }

    private func write(_ reviews: [Review]) {
        guard let data = try? JSONEncoder().encode(reviews) else { return }
        defaults.set(data, forKey: key)
    }
}
