import Foundation

struct MockMovieService: MovieServicing {
    private let movies = [
        Movie(id: 1, title: "Inception", overview: "A thief enters dreams to steal secrets.",
              posterPath: nil, releaseDate: "2010-07-16", voteAverage: 8.4),
        Movie(id: 2, title: "Interstellar", overview: "Explorers travel through a wormhole in search of a new home.",
              posterPath: nil, releaseDate: "2014-11-05", voteAverage: 8.6),
        Movie(id: 3, title: "The Prestige", overview: "Two magicians compete to create the best illusion.",
              posterPath: nil, releaseDate: "2006-10-20", voteAverage: 8.2)
    ]

    func searchMovies(query: String, completion: @escaping (Result<[Movie], Error>) -> Void) {
        let matches = movies.filter { $0.title.localizedCaseInsensitiveContains(query) }
        completion(.success(matches))
    }

    func fetchPopularMovies(completion: @escaping (Result<[Movie], Error>) -> Void) {
        completion(.success(movies))
    }
}
