import SwiftUI

struct StockListView: View {

    private let repository: any StockRepositoryProtocol
    @State private var viewModel: StockListViewModel

    init(repository: any StockRepositoryProtocol) {
        self.repository = repository
        _viewModel = State(initialValue: StockListViewModel(repository: repository))
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Markets")
                .searchable(text: $viewModel.searchText, prompt: "Search stocks")
                .navigationDestination(for: Stock.self) { stock in
                    StockDetailView(stock: stock, repository: repository)
                }
                .alert("Error", isPresented: errorBinding) {
                    Button("Retry") {
                        viewModel.stopAutoRefresh()
                        viewModel.startAutoRefresh()
                    }
                    Button("Dismiss", role: .cancel) { }
                } message: {
                    Text(viewModel.errorMessage ?? "")
                }
        }
        .onAppear {
            viewModel.startAutoRefresh()
        }
        .onDisappear {
            viewModel.stopAutoRefresh()
        }
    }

    // MARK: - Private

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading {
            ProgressView("Loading markets…")
        } else if viewModel.filteredStocks.isEmpty && !viewModel.searchText.isEmpty {
            ContentUnavailableView.search(text: viewModel.searchText)
        } else {
            List(viewModel.filteredStocks) { stock in
                NavigationLink(value: stock) {
                    StockRowView(stock: stock)
                }
            }
        }
    }

    private var errorBinding: Binding<Bool> {
        Binding(
            get: { viewModel.errorMessage != nil },
            set: { _ in viewModel.errorMessage = nil }
        )
    }
}

#Preview {
    StockListView(repository: PreviewStockRepository())
}
