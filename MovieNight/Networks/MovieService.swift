import Foundation

protocol MovieServicing {
    func searchMovies(query: String, completion: @escaping (Result<[Movie], Error>) -> Void)
    func fetchPopularMovies(completion: @escaping (Result<[Movie], Error>) -> Void)
}

struct TMDBMovieService: MovieServicing {
    private let baseURL = "https://api.themoviedb.org/3"

    private var apiKey: String {
        Bundle.main.object(forInfoDictionaryKey: "TMDB_API_KEY") as? String ?? ""
    }

    func searchMovies(query: String, completion: @escaping (Result<[Movie], Error>) -> Void) {
        fetchMovies(path: "/search/movie",
                    queryItems: [URLQueryItem(name: "query", value: query)],
                    completion: completion)
    }

    func fetchPopularMovies(completion: @escaping (Result<[Movie], Error>) -> Void) {
        fetchMovies(path: "/movie/popular", queryItems: [], completion: completion)
    }

    private func fetchMovies(path: String,
                             queryItems: [URLQueryItem],
                             completion: @escaping (Result<[Movie], Error>) -> Void) {
        guard !apiKey.isEmpty else {
            completion(.failure(NetworkError.missingAPIKey))
            return
        }

        var components = URLComponents(string: baseURL + path)
        components?.queryItems = [URLQueryItem(name: "api_key", value: apiKey)] + queryItems
        guard let url = components?.url else {
            completion(.failure(NetworkError.invalidURL))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error {
                completion(.failure(error))
                return
            }
            if let httpResponse = response as? HTTPURLResponse,
               !(200...299).contains(httpResponse.statusCode) {
                completion(.failure(NetworkError.badStatus(httpResponse.statusCode)))
                return
            }
            guard let data else {
                completion(.failure(NetworkError.noData))
                return
            }
            do {
                let decoded = try JSONDecoder().decode(MovieListResponse.self, from: data)
                completion(.success(decoded.results))
            } catch {
                print(error)
                completion(.failure(error))
            }
        }.resume()
    }
}
