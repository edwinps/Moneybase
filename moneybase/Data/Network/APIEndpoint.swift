import Foundation

enum APIEndpoint {
    case marketSummary(region: String = "US")
    case stockDetail(symbol: String, region: String = "US")

    var urlRequest: URLRequest {
        var components = URLComponents(string: APIConfig.baseURL)!
        switch self {
        case .marketSummary(let region):
            components.path = "/market/v2/get-summary"
            components.queryItems = [URLQueryItem(name: "region", value: region)]
        case .stockDetail(let symbol, let region):
            components.path = "/stock/v2/get-summary"
            components.queryItems = [
                URLQueryItem(name: "symbol", value: symbol),
                URLQueryItem(name: "region", value: region)
            ]
        }
        var request = URLRequest(url: components.url!)
        request.setValue(APIConfig.host, forHTTPHeaderField: "x-rapidapi-host")
        request.setValue(APIConfig.apiKey, forHTTPHeaderField: "x-rapidapi-key")
        return request
    }
}
