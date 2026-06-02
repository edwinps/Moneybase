import Foundation

struct StockDetailResponse: Decodable {
    let quoteSummary: QuoteSummaryData

    struct QuoteSummaryData: Decodable {
        let result: [ResultDTO]?
    }

    struct ResultDTO: Decodable {
        let price: PriceDTO?
        let summaryDetail: SummaryDetailDTO?
    }

    struct PriceDTO: Decodable {
        let shortName: String?
        let regularMarketPrice: RawValue?
        let regularMarketChange: RawValue?
        let regularMarketChangePercent: RawValue?
        let marketCap: RawValue?
        let regularMarketVolume: RawValue?
    }

    struct SummaryDetailDTO: Decodable {
        let fiftyTwoWeekHigh: RawValue?
        let fiftyTwoWeekLow: RawValue?
        let averageVolume: RawValue?
        let trailingPE: RawValue?
    }

    struct RawValue: Decodable {
        let raw: Double?
    }
}
