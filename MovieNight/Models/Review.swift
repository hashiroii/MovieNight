import Foundation

enum Rating: Int, CaseIterable {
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

struct Review {
    let movieID: Int
    let rating: Rating
    let text: String
    let watchedDate: Date
    let wouldWatchAgain: Bool
}
