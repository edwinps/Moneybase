import SwiftUI

@main
struct moneybaseApp: App {
    private let repository = StockRepository()

    var body: some Scene {
        WindowGroup {
            StockListView(repository: repository)
        }
    }
}
