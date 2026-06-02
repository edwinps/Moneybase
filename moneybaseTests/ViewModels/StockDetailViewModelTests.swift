import Testing
@testable import moneybase

@MainActor
struct StockDetailViewModelTests {

    private func makeDetail(symbol: String) -> StockDetail {
        StockDetail(
            symbol: symbol, name: "Test Corp",
            price: 150.5, change: 1.5, changePercent: 1.0,
            marketCap: 2_500_000_000_000, volume: 50_000_000,
            fiftyTwoWeekHigh: 200.0, fiftyTwoWeekLow: 120.0,
            averageVolume: 60_000_000, peRatio: 25.5
        )
    }

    @Test func loadsDetailSuccessfully() async {
        let repo = MockStockRepository()
        repo.stubbedDetail = makeDetail(symbol: "AAPL")
        let vm = StockDetailViewModel(repository: repo)

        await vm.load(symbol: "AAPL")

        #expect(vm.detail?.symbol == "AAPL")
        #expect(vm.detail?.name == "Test Corp")
        #expect(vm.detail?.price == 150.5)
        #expect(vm.errorMessage == nil)
        #expect(vm.isLoading == false)
    }

    @Test func setsErrorOnFailure() async {
        let repo = MockStockRepository()
        repo.shouldThrow = true
        let vm = StockDetailViewModel(repository: repo)

        await vm.load(symbol: "AAPL")

        #expect(vm.errorMessage != nil)
        #expect(vm.detail == nil)
        #expect(vm.isLoading == false)
    }

    @Test func isLoadingResetAfterLoad() async {
        let repo = MockStockRepository()
        repo.stubbedDetail = makeDetail(symbol: "AAPL")
        let vm = StockDetailViewModel(repository: repo)

        #expect(vm.isLoading == false)
        await vm.load(symbol: "AAPL")
        #expect(vm.isLoading == false)
    }
}
