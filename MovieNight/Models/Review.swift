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

    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter
    }()

    var posterURL: URL? {
        .tmdbPoster(path: posterPath, width: 342)
    }

    var watchedDateText: String {
        Self.dateFormatter.string(from: watchedDate)
    }
}
