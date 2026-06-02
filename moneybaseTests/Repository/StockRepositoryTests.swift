import Testing
import Foundation
@testable import moneybase

struct StockRepositoryTests {

    // MARK: - fetchMarketSummary

    @Test func parsesMarketSummarySuccessfully() async throws {
        let json = """
        {
          "marketSummaryAndSparkResponse": {
            "result": [
              {
                "symbol": "^GSPC",
                "shortName": "S&P 500",
                "fullExchangeName": "SNP",
                "regularMarketPrice": { "raw": 4150.23 },
                "regularMarketChange": { "raw": -12.5 },
                "regularMarketChangePercent": { "raw": -0.003 }
              }
            ]
          }
        }
        """
        let client = MockNetworkClient()
        client.responseData = Data(json.utf8)
        let repo = await StockRepository(client: client)

        let stocks = try await repo.fetchMarketSummary()

        #expect(stocks.count == 1)
        #expect(stocks[0].symbol == "^GSPC")
        #expect(stocks[0].name == "S&P 500")
        #expect(stocks[0].price == 4150.23)
        #expect(stocks[0].change == -12.5)
        #expect(abs(stocks[0].changePercent - (-0.3)) < 0.001)
    }

    @Test func skipsResultsWithMissingPrice() async throws {
        let json = """
        {
          "marketSummaryAndSparkResponse": {
            "result": [
              { "symbol": "NO_PRICE", "shortName": "No Price" }
            ]
          }
        }
        """
        let client = MockNetworkClient()
        client.responseData = Data(json.utf8)
        let repo = await StockRepository(client: client)

        let stocks = try await repo.fetchMarketSummary()

        #expect(stocks.isEmpty)
    }

    @Test func throwsOnNetworkError() async {
        let client = MockNetworkClient()
        client.shouldThrow = true
        let repo = await StockRepository(client: client)

        await #expect(throws: URLError.self) {
            try await repo.fetchMarketSummary()
        }
    }

    // MARK: - fetchStockDetail

    @Test func parsesStockDetailSuccessfully() async throws {
        let json = """
        {
          "quoteSummary": {
            "result": [{
              "price": {
                "shortName": "Apple Inc.",
                "regularMarketPrice": { "raw": 150.23 },
                "regularMarketChange": { "raw": 1.23 },
                "regularMarketChangePercent": { "raw": 0.00823 },
                "marketCap": { "raw": 2500000000000 },
                "regularMarketVolume": { "raw": 50000000 }
              },
              "summaryDetail": {
                "fiftyTwoWeekHigh": { "raw": 200.0 },
                "fiftyTwoWeekLow": { "raw": 120.0 },
                "averageVolume": { "raw": 60000000 },
                "trailingPE": { "raw": 25.5 }
              }
            }],
            "error": null
          }
        }
        """
        let client = MockNetworkClient()
        client.responseData = Data(json.utf8)
        let repo = await StockRepository(client: client)

        let detail = try await repo.fetchStockDetail(symbol: "AAPL")

        #expect(detail.name == "Apple Inc.")
        #expect(detail.price == 150.23)
        #expect(detail.marketCap == 2_500_000_000_000)
        #expect(detail.fiftyTwoWeekHigh == 200.0)
        #expect(detail.fiftyTwoWeekLow == 120.0)
        #expect(detail.peRatio == 25.5)
    }

    @Test func throwsWhenDetailResultIsEmpty() async throws {
        let json = """
        { "quoteSummary": { "result": [] } }
        """
        let client = MockNetworkClient()
        client.responseData = Data(json.utf8)
        let repo = await StockRepository(client: client)

        await #expect(throws: URLError.self) {
            try await repo.fetchStockDetail(symbol: "AAPL")
        }
    }
}
