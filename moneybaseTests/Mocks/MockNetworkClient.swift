import Foundation
@testable import moneybase

final class MockNetworkClient: NetworkClientProtocol, @unchecked Sendable {
    var responseData: Data = Data()
    var shouldThrow: Bool = false

    func fetch<T: Decodable>(_ endpoint: APIEndpoint) async throws -> T {
        if shouldThrow { throw URLError(.notConnectedToInternet) }
        return try JSONDecoder().decode(T.self, from: responseData)
    }
}
