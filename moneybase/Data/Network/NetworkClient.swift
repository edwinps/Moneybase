import Foundation

final class NetworkClient: NetworkClientProtocol, @unchecked Sendable {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetch<T: Decodable>(_ endpoint: APIEndpoint) async throws -> T {
        let request = endpoint.urlRequest

        #if DEBUG
        print("─────────────────────────────────────")
        print("→ REQUEST")
        print("  URL:    \(request.url?.absoluteString ?? "nil")")
        print("  Method: \(request.httpMethod ?? "GET")")
        #endif

        let (data, response) = try await session.data(for: request)
        let http = response as? HTTPURLResponse

        #if DEBUG
        print("← RESPONSE")
        print("  Status: \(http?.statusCode ?? -1)")
        print("  Bytes:  \(data.count)")
        print("  Body:   \(String(data: data, encoding: .utf8) ?? "<non-utf8>")")
        print("─────────────────────────────────────")
        #endif

        guard let http, (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        guard !data.isEmpty else {
            throw URLError(.zeroByteResource)
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            #if DEBUG
            print("  ⚠️ DECODE ERROR: \(error)")
            #endif
            throw error
        }
    }
}
