import SwiftUI

struct StockDetailView: View {

    let stock: Stock
    @State private var viewModel: StockDetailViewModel

    init(stock: Stock, repository: any StockRepositoryProtocol) {
        self.stock = stock
        _viewModel = State(initialValue: StockDetailViewModel(repository: repository))
    }

    var body: some View {
        List {
            priceSection
            if let detail = viewModel.detail {
                marketDataSection(detail)
                rangeSection(detail)
            }
        }
        .navigationTitle(stock.symbol)
        .navigationBarTitleDisplayMode(.large)
        .overlay {
            if viewModel.isLoading { ProgressView() }
        }
        .alert("Error", isPresented: errorBinding) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
        .task {
            await viewModel.load(symbol: stock.symbol)
        }
    }

    // MARK: - Sections

    private var priceSection: some View {
        Section {
            LabeledContent("Price") {
                Text(stock.price, format: .number.precision(.fractionLength(2)))
                    .font(.title2.weight(.bold))
            }
            LabeledContent("Change") {
                HStack(spacing: 4) {
                    Image(systemName: stock.changePercent >= 0 ? "arrow.up.right" : "arrow.down.right")
                    Text(stock.changePercent.formatted(.changePercent))
                }
                .foregroundStyle(stock.changePercent >= 0 ? .green : .red)
            }
            if !stock.exchange.isEmpty {
                LabeledContent("Exchange", value: stock.exchange)
            }
        } header: {
            Text(viewModel.detail?.name ?? stock.name)
                .font(.headline)
                .textCase(nil)
        }
    }

    private func marketDataSection(_ detail: StockDetail) -> some View {
        Section("Market Data") {
            if let cap = detail.marketCap {
                LabeledContent("Market Cap", value: cap.abbreviated)
            }
            if let vol = detail.volume {
                LabeledContent("Volume", value: vol.abbreviated)
            }
            if let avgVol = detail.averageVolume {
                LabeledContent("Avg Volume", value: avgVol.abbreviated)
            }
            if let pe = detail.peRatio {
                LabeledContent("P/E Ratio") {
                    Text(pe, format: .number.precision(.fractionLength(2)))
                }
            }
        }
    }

    private func rangeSection(_ detail: StockDetail) -> some View {
        Section("52-Week Range") {
            if let high = detail.fiftyTwoWeekHigh {
                LabeledContent("High") {
                    Text(high, format: .number.precision(.fractionLength(2)))
                        .foregroundStyle(.green)
                }
            }
            if let low = detail.fiftyTwoWeekLow {
                LabeledContent("Low") {
                    Text(low, format: .number.precision(.fractionLength(2)))
                        .foregroundStyle(.red)
                }
            }
        }
    }

    // MARK: - Private

    private var errorBinding: Binding<Bool> {
        Binding(
            get: { viewModel.errorMessage != nil },
            set: { _ in viewModel.errorMessage = nil }
        )
    }
}

private extension Double {
    var abbreviated: String {
        switch abs(self) {
        case 1_000_000_000_000...: return String(format: "%.2fT", self / 1_000_000_000_000)
        case 1_000_000_000...:     return String(format: "%.2fB", self / 1_000_000_000)
        case 1_000_000...:         return String(format: "%.2fM", self / 1_000_000)
        case 1_000...:             return String(format: "%.2fK", self / 1_000)
        default:                   return String(format: "%.2f", self)
        }
    }
}


#Preview {
    NavigationStack {
        StockDetailView(stock: .apple, repository: PreviewStockRepository())
    }
}
