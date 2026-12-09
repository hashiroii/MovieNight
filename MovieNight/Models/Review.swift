import Foundation

enum Rating: Int, CaseIterable, Codable {
    case terrible = 1, poor, okay, good, excellent

    var emoji: String {
        switch self {
        case .terrible: return "😡"
        case .poor: return "😕"
        case .okay: return "😐"
        case .good: return "🙂"
        case .excellent: return "🤩"
        }
    }
}

struct Review: Codable {
    let movieID: Int
    let movieTitle: String
    let posterPath: String?
    let rating: Rating
    let text: String
    let watchedDate: Date
    let wouldWatchAgain: Bool

    var posterURL: URL? {
        guard let posterPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w342\(posterPath)")
    }
}
