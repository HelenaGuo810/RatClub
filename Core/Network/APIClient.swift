import Foundation

// MARK: - API Client
// Thin async/await HTTP wrapper. Replace `baseURL` with your actual backend.

final class APIClient {

    static let shared = APIClient()
    private init() {}

    private let baseURL = URL(string: "https://api.spot-me.io/v1")!
    private let session: URLSession = {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 30
        return URLSession(configuration: config)
    }()

    // MARK: - Generic request
    func request<T: Decodable>(
        _ endpoint: Endpoint,
        as type: T.Type = T.self
    ) async throws -> T {
        let urlRequest = try endpoint.asURLRequest(baseURL: baseURL)
        let (data, response) = try await session.data(for: urlRequest)

        guard let http = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        guard (200..<300).contains(http.statusCode) else {
            throw APIError.http(statusCode: http.statusCode)
        }

        return try JSONDecoder.spotMe.decode(T.self, from: data)
    }
}

// MARK: - Endpoint
struct Endpoint {
    let path: String
    let method: HTTPMethod
    var queryItems: [URLQueryItem] = []
    var body: Data? = nil
    var headers: [String: String] = [:]

    func asURLRequest(baseURL: URL) throws -> URLRequest {
        var components = URLComponents(url: baseURL.appendingPathComponent(path), resolvingAgainstBaseURL: false)!
        if !queryItems.isEmpty { components.queryItems = queryItems }

        var request = URLRequest(url: components.url!)
        request.httpMethod = method.rawValue
        request.httpBody = body
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        headers.forEach { request.setValue($1, forHTTPHeaderField: $0) }
        return request
    }
}

// MARK: - HTTPMethod
enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}

// MARK: - Errors
enum APIError: LocalizedError {
    case invalidResponse
    case http(statusCode: Int)
    case noData

    var errorDescription: String? {
        switch self {
        case .invalidResponse:      return "Invalid server response."
        case .http(let code):       return "HTTP error \(code)."
        case .noData:               return "No data received."
        }
    }
}

// MARK: - Convenience Endpoints
extension Endpoint {
    static func login(email: String, password: String) -> Endpoint {
        let body = try? JSONEncoder().encode(["email": email, "password": password])
        return Endpoint(path: "/auth/login", method: .post, body: body)
    }

    static func register(name: String, email: String, password: String) -> Endpoint {
        let body = try? JSONEncoder().encode(["name": name, "email": email, "password": password])
        return Endpoint(path: "/auth/register", method: .post, body: body)
    }

    static func nearbyUsers(lat: Double, lon: Double, radiusMiles: Double = 5) -> Endpoint {
        Endpoint(path: "/matching/nearby", method: .get, queryItems: [
            URLQueryItem(name: "lat", value: "\(lat)"),
            URLQueryItem(name: "lon", value: "\(lon)"),
            URLQueryItem(name: "radius", value: "\(radiusMiles)"),
        ])
    }

    static func communityFeed(page: Int = 1) -> Endpoint {
        Endpoint(path: "/community/feed", method: .get, queryItems: [
            URLQueryItem(name: "page", value: "\(page)"),
        ])
    }

    static func conversations() -> Endpoint {
        Endpoint(path: "/chat/conversations", method: .get)
    }

    static func messages(conversationId: String) -> Endpoint {
        Endpoint(path: "/chat/conversations/\(conversationId)/messages", method: .get)
    }
}

// MARK: - JSON Decoder
extension JSONDecoder {
    static let spotMe: JSONDecoder = {
        let d = JSONDecoder()
        d.keyDecodingStrategy = .convertFromSnakeCase
        d.dateDecodingStrategy = .iso8601
        return d
    }()
}
