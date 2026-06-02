import Foundation
import Observation

@Observable
@MainActor
final class StockDetailViewModel {

    var detail: StockDetail?
    var isLoading = false
    var errorMessage: String?

    private let repository: any StockRepositoryProtocol

    init(repository: any StockRepositoryProtocol) {
        self.repository = repository
    }

    func load(symbol: String) async {
        isLoading = true
        errorMessage = nil
        do {
            detail = try await repository.fetchStockDetail(symbol: symbol)
        } catch let urlError as URLError where urlError.code == .zeroByteResource {
            // Index symbols (^GSPC, ^DJI) return 204 — no extended detail available
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
