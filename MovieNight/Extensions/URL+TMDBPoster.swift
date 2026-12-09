import Foundation

extension URL {

    static func tmdbPoster(path: String?, width: Int) -> URL? {
        guard let path else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w\(width)\(path)")
    }
}
