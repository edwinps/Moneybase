import Foundation
import Observation

@Observable
@MainActor
final class StockListViewModel {

    // MARK: - State

    var stocks: [Stock] = []
    var searchText = ""
    var isLoading = false
    var errorMessage: String?

    var filteredStocks: [Stock] {
        guard !searchText.isEmpty else { return stocks }
        let query = searchText.lowercased()
        return stocks.filter {
            $0.symbol.lowercased().contains(query) ||
            $0.name.lowercased().contains(query)
        }
    }

    // MARK: - Init

    private let repository: any StockRepositoryProtocol
    private var refreshTask: Task<Void, Never>?

    init(repository: any StockRepositoryProtocol) {
        self.repository = repository
    }

    // MARK: - Lifecycle

    func startAutoRefresh() {
        guard refreshTask == nil else { return }
        refreshTask = Task {
            while !Task.isCancelled {
                await loadStocks()
                try? await Task.sleep(for: .seconds(8))
            }
        }
    }

    func stopAutoRefresh() {
        refreshTask?.cancel()
        refreshTask = nil
    }

    // MARK: - Private

    private func loadStocks() async {
        if stocks.isEmpty { isLoading = true }
        errorMessage = nil
        do {
            stocks = try await repository.fetchMarketSummary()
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
