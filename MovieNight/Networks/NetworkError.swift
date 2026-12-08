import Foundation

enum NetworkError: LocalizedError {
    case missingAPIKey
    case invalidURL
    case badStatus(Int)
    case noData

    var errorDescription: String? {
        switch self {
        case .missingAPIKey:
            return "TMDB API key is missing. Add it to Secrets.xcconfig."
        case .invalidURL:
            return "Couldn't build the request."
        case .badStatus(let code):
            return "The server returned an error (\(code))."
        case .noData:
            return "The server sent an empty response."
        }
    }
}
