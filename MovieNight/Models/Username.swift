import Foundation

/// A guest's @username. Creating one checks the text once, so the rest of the app
/// never has to repeat that rule.
struct Username: Equatable {

    /// Lowercased, without the "@".
    let value: String

    /// "@magzhan": how a username is shown and saved in a room.
    var handle: String { "@" + value }

    private static let allowed = Set("abcdefghijklmnopqrstuvwxyz0123456789_.")
    static let rule = "A username is 3 to 20 letters, digits, _ or . (English letters only)."

    /// "@Magzhan", "magzhan" and " @magzhan " all become "@magzhan". Anything else is nil.
    init?(_ text: String) {
        var name = text.trimmed.lowercased()
        if name.hasPrefix("@") {
            name.removeFirst()
        }
        guard (3...20).contains(name.count),
              name.allSatisfy({ Username.allowed.contains($0) }) else {
            return nil
        }
        value = name
    }
}
