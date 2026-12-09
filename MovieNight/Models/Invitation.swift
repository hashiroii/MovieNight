import Foundation

struct Invitation: Codable {
    let id: UUID
    let roomName: String
    let host: String
    let movieTitle: String?
    let date: Date

    var detailText: String {
        let movie = movieTitle ?? "Movie not chosen yet"
        return "\(host) invited you · \(movie) · \(date.formatted(date: .abbreviated, time: .shortened))"
    }

    /// The room we join after accepting. The host is the only guest we know about.
    func makeRoom() -> Room {
        Room(id: id, name: roomName, movieTitle: movieTitle, date: date, guests: [host])
    }
}

extension Invitation {
    /// There is no backend, so nobody can really invite us. These show up on the first launch.
    static func samples(now: Date = Date()) -> [Invitation] {
        let day: TimeInterval = 24 * 60 * 60
        return [
            Invitation(id: UUID(), roomName: "Friday Horror Night", host: "Magzhan",
                       movieTitle: "The Lighthouse", date: now.addingTimeInterval(2 * day)),
            Invitation(id: UUID(), roomName: "Weekend Marathon", host: "Aigerim",
                       movieTitle: nil, date: now.addingTimeInterval(4 * day))
        ]
    }
}
