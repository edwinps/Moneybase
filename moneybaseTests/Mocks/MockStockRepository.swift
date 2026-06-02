import Foundation
@testable import moneybase

final class MockStockRepository: StockRepositoryProtocol, @unchecked Sendable {
    var stubbedStocks: [Stock] = []
    var stubbedDetail: StockDetail?
    var shouldThrow: Bool = false

    func fetchMarketSummary() async throws -> [Stock] {
        if shouldThrow { throw URLError(.notConnectedToInternet) }
        return stubbedStocks
    }

    func fetchStockDetail(symbol: String) async throws -> StockDetail {
        if shouldThrow { throw URLError(.notConnectedToInternet) }
        return stubbedDetail ?? StockDetail(
            symbol: symbol, name: symbol,
            price: 0, change: 0, changePercent: 0,
            marketCap: nil, volume: nil,
            fiftyTwoWeekHigh: nil, fiftyTwoWeekLow: nil,
            averageVolume: nil, peRatio: nil
        )
    }
}
