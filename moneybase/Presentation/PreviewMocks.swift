#if DEBUG
import Foundation

extension Stock {
    static let apple    = Stock(id: "AAPL",  symbol: "AAPL",  name: "Apple Inc.",      price: 189.30, change:  2.45, changePercent:  1.31, exchange: "NASDAQ")
    static let tesla    = Stock(id: "TSLA",  symbol: "TSLA",  name: "Tesla Inc.",       price: 248.50, change: -5.20, changePercent: -2.05, exchange: "NASDAQ")
    static let google   = Stock(id: "GOOGL", symbol: "GOOGL", name: "Alphabet Inc.",    price: 175.10, change:  0.90, changePercent:  0.52, exchange: "NASDAQ")
    static let sp500    = Stock(id: "^GSPC", symbol: "^GSPC", name: "S&P 500",          price: 5308.13, change: -12.30, changePercent: -0.23, exchange: "SNP")
    static let dow      = Stock(id: "^DJI",  symbol: "^DJI",  name: "Dow Jones",        price: 39118.86, change: 134.21, changePercent: 0.34, exchange: "DJI")

    static let mockList: [Stock] = [apple, tesla, google, sp500, dow]
}

extension StockDetail {
    static let apple = StockDetail(
        symbol: "AAPL",
        name: "Apple Inc.",
        price: 189.30,
        change: 2.45,
        changePercent: 1.31,
        marketCap: 2_940_000_000_000,
        volume: 54_321_000,
        fiftyTwoWeekHigh: 199.62,
        fiftyTwoWeekLow: 164.08,
        averageVolume: 58_000_000,
        peRatio: 31.2
    )
}

final class PreviewStockRepository: StockRepositoryProtocol, @unchecked Sendable {
    func fetchMarketSummary() async throws -> [Stock] { Stock.mockList }
    func fetchStockDetail(symbol: String) async throws -> StockDetail { .apple }
}
#endif
