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

    /// Everyone in the room, one name per line. The person who created it comes first.
    var guestsText: String {
        (["You (owner)"] + guests).joined(separator: "\n")
    }

    /// Rooms are structs, so choosing a movie makes a new copy with the same id.
    func withMovie(_ title: String) -> Room {
        Room(id: id, name: name, movieTitle: title, date: date, guests: guests)
    }

    func hasGuest(_ username: Username) -> Bool {
        guests.contains(username.handle)
    }

    /// Same idea as withMovie: a new copy with one more guest at the end.
    func withGuest(_ username: Username) -> Room {
        Room(id: id, name: name, movieTitle: movieTitle, date: date, guests: guests + [username.handle])
    }
}
