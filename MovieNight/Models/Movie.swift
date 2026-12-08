import Foundation

struct Movie: Decodable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let releaseDate: String?
    let voteAverage: Double

    enum CodingKeys: String, CodingKey {
        case id, title, overview
        case posterPath = "poster_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
    }

    var posterURL: URL? {
        guard let posterPath else { return nil }
        return URL(string: "https://image.tmdb.org/t/p/w185\(posterPath)")
    }

    var year: String {
        guard let releaseDate, releaseDate.count >= 4 else { return "Unknown" }
        return String(releaseDate.prefix(4))
    }

    var ratingText: String {
        String(format: "%.1f", voteAverage)
    }
}

struct MovieListResponse: Decodable {
    let results: [Movie]
}
