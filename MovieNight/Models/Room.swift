import Foundation

struct Room: Codable, MovieNightPlan {
    let id: UUID
    let name: String
    let movieTitle: String?
    let date: Date
    let guests: [String]

    var detailText: String {
        let line = "\(movieText) · \(dateText)"
        return guests.isEmpty ? line : line + "\nWith " + guests.joined(separator: ", ")
    }
}
