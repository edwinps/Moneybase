import Foundation

struct MarketSummaryResponse: Decodable {
    let marketSummaryAndSparkResponse: MarketSummaryData

    struct MarketSummaryData: Decodable {
        let result: [ResultDTO]
    }

    struct ResultDTO: Decodable {
        let symbol: String
        let shortName: String?
        let fullExchangeName: String?
        let regularMarketPrice: RawValue?
        let regularMarketChange: RawValue?
        let regularMarketChangePercent: RawValue?
    }

    struct RawValue: Decodable {
        let raw: Double?
    }
}
