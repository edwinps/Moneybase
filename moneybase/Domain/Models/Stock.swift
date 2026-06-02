import Foundation

struct Stock: Identifiable, Equatable, Hashable, Sendable {
    let id: String
    let symbol: String
    let name: String
    let price: Double
    let change: Double
    let changePercent: Double
    let exchange: String
}
