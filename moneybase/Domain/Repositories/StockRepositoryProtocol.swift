import Foundation

protocol StockRepositoryProtocol: Sendable {
    func fetchMarketSummary() async throws -> [Stock]
    func fetchStockDetail(symbol: String) async throws -> StockDetail
}
