import Foundation

struct Room: Codable {
    let id: UUID
    let name: String
    let movieTitle: String?
    let date: Date
    let guests: [String]

    var dateText: String {
        date.formatted(date: .abbreviated, time: .shortened)
    }

    var detailText: String {
        let movie = movieTitle ?? "Movie not chosen yet"
        let line = "\(movie) · \(dateText)"
        return guests.isEmpty ? line : line + "\nWith " + guests.joined(separator: ", ")
    }
}
