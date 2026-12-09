import Foundation

/// Something planned for a date that may have a movie: a room or an invitation to one.
protocol MovieNightPlan {
    var movieTitle: String? { get }
    var date: Date { get }
}

extension MovieNightPlan {
    var movieText: String {
        movieTitle ?? "Movie not chosen yet"
    }

    var dateText: String {
        date.formatted(date: .abbreviated, time: .shortened)
    }
}
