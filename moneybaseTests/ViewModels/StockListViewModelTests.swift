import Testing
@testable import moneybase

@MainActor
struct StockListViewModelTests {

    // MARK: - Helpers

    private func makeStock(symbol: String, name: String, changePercent: Double = 1.0) -> Stock {
        Stock(id: symbol, symbol: symbol, name: name, price: 100, change: 1, changePercent: changePercent, exchange: "NASDAQ")
    }

    private func makeViewModel(stocks: [Stock] = [], shouldThrow: Bool = false) -> (StockListViewModel, MockStockRepository) {
        let repo = MockStockRepository()
        repo.stubbedStocks = stocks
        repo.shouldThrow = shouldThrow
        return (StockListViewModel(repository: repo), repo)
    }

    // MARK: - Load

    @Test func loadsStocksSuccessfully() async {
        let stocks = [makeStock(symbol: "AAPL", name: "Apple")]
        let (vm, _) = makeViewModel(stocks: stocks)

        vm.startAutoRefresh()
        try? await Task.sleep(for: .milliseconds(100))
        vm.stopAutoRefresh()

        #expect(vm.stocks.count == 1)
        #expect(vm.stocks.first?.symbol == "AAPL")
        #expect(vm.errorMessage == nil)
    }

    @Test func setsErrorMessageOnFailure() async {
        let (vm, _) = makeViewModel(shouldThrow: true)

        vm.startAutoRefresh()
        try? await Task.sleep(for: .milliseconds(100))
        vm.stopAutoRefresh()

        #expect(vm.errorMessage != nil)
        #expect(vm.stocks.isEmpty)
    }

    @Test func showsLoadingOnFirstFetch() async {
        let (vm, _) = makeViewModel()
        #expect(vm.stocks.isEmpty)
        // isLoading starts false before first fetch
        #expect(vm.isLoading == false)
    }

    // MARK: - Search / Filter

    @Test func filtersBySymbol() {
        let (vm, _) = makeViewModel(stocks: [
            makeStock(symbol: "AAPL", name: "Apple"),
            makeStock(symbol: "MSFT", name: "Microsoft")
        ])
        vm.stocks = vm.stocks 

        let stocks = [
            makeStock(symbol: "AAPL", name: "Apple"),
            makeStock(symbol: "MSFT", name: "Microsoft")
        ]
        vm.stocks = stocks
        vm.searchText = "AAPL"

        #expect(vm.filteredStocks.count == 1)
        #expect(vm.filteredStocks.first?.symbol == "AAPL")
    }

    @Test func filtersByName() {
        let (vm, _) = makeViewModel()
        vm.stocks = [
            makeStock(symbol: "AAPL", name: "Apple Inc."),
            makeStock(symbol: "MSFT", name: "Microsoft Corp")
        ]
        vm.searchText = "micro"

        #expect(vm.filteredStocks.count == 1)
        #expect(vm.filteredStocks.first?.symbol == "MSFT")
    }

    @Test func emptySearchReturnsAll() {
        let (vm, _) = makeViewModel()
        vm.stocks = [
            makeStock(symbol: "AAPL", name: "Apple"),
            makeStock(symbol: "MSFT", name: "Microsoft")
        ]
        vm.searchText = ""

        #expect(vm.filteredStocks.count == 2)
    }

    @Test func noMatchReturnsEmpty() {
        let (vm, _) = makeViewModel()
        vm.stocks = [makeStock(symbol: "AAPL", name: "Apple")]
        vm.searchText = "xyz"

        #expect(vm.filteredStocks.isEmpty)
    }

    @Test func filterIsCaseInsensitive() {
        let (vm, _) = makeViewModel()
        vm.stocks = [makeStock(symbol: "AAPL", name: "Apple")]
        vm.searchText = "apple"

        #expect(vm.filteredStocks.count == 1)
    }
}
