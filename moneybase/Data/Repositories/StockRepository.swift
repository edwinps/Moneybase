import Foundation

final class StockRepository: StockRepositoryProtocol, @unchecked Sendable {
    private let client: any NetworkClientProtocol

    init(client: any NetworkClientProtocol = NetworkClient()) {
        self.client = client
    }

    func fetchMarketSummary() async throws -> [Stock] {
        let response: MarketSummaryResponse = try await client.fetch(.marketSummary())
        return response.marketSummaryAndSparkResponse.result.compactMap { dto in
            guard let price = dto.regularMarketPrice?.raw else { return nil }
            return Stock(
                id: dto.symbol,
                symbol: dto.symbol,
                name: dto.shortName ?? dto.symbol,
                price: price,
                change: dto.regularMarketChange?.raw ?? 0,
                changePercent: (dto.regularMarketChangePercent?.raw ?? 0) * 100,
                exchange: dto.fullExchangeName ?? ""
            )
        }
    }

    func fetchStockDetail(symbol: String) async throws -> StockDetail {
        let response: StockDetailResponse = try await client.fetch(.stockDetail(symbol: symbol))
        guard let result = response.quoteSummary.result?.first else {
            throw URLError(.cannotParseResponse)
        }
        let price = result.price
        let summary = result.summaryDetail
        return StockDetail(
            symbol: symbol,
            name: price?.shortName ?? symbol,
            price: price?.regularMarketPrice?.raw ?? 0,
            change: price?.regularMarketChange?.raw ?? 0,
            changePercent: (price?.regularMarketChangePercent?.raw ?? 0) * 100,
            marketCap: price?.marketCap?.raw,
            volume: price?.regularMarketVolume?.raw,
            fiftyTwoWeekHigh: summary?.fiftyTwoWeekHigh?.raw,
            fiftyTwoWeekLow: summary?.fiftyTwoWeekLow?.raw,
            averageVolume: summary?.averageVolume?.raw,
            peRatio: summary?.trailingPE?.raw
        )
    }
}
