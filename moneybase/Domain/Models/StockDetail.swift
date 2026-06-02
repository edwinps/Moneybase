import Foundation

struct StockDetail: Sendable {
    let symbol: String
    let name: String
    let price: Double
    let change: Double
    let changePercent: Double
    let marketCap: Double?
    let volume: Double?
    let fiftyTwoWeekHigh: Double?
    let fiftyTwoWeekLow: Double?
    let averageVolume: Double?
    let peRatio: Double?
}
