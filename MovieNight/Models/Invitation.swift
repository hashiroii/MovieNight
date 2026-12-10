import Foundation

struct Invitation: Codable, MovieNightPlan {
    let id: UUID
    let roomName: String
    let host: String
    let movieTitle: String?
    let date: Date

    var detailText: String {
        "\(host) invited you · \(movieText) · \(dateText)"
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
            Invitation(id: UUID(), roomName: "Friday Horror Night", host: "@magzhan",
                       movieTitle: "The Lighthouse", date: now.addingTimeInterval(2 * day)),
            Invitation(id: UUID(), roomName: "Weekend Marathon", host: "@aigerim",
                       movieTitle: nil, date: now.addingTimeInterval(4 * day))
        ]
    }
}
