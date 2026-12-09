import Foundation

struct Profile: Codable {
    var name: String
    var username: String
    var bio: String

    static let placeholder = Profile(name: "Movie Fan",
                                     username: "moviefan",
                                     bio: "Movie nights and good company")
}
