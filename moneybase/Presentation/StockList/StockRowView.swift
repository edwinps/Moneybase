import SwiftUI

struct StockRowView: View {
    let stock: Stock

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(stock.symbol)
                    .font(.headline)
                Text(stock.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 2) {
                Text(stock.price, format: .number.precision(.fractionLength(2)))
                    .font(.subheadline.weight(.semibold))
                Text(stock.changePercent.formatted(.changePercent))
                    .font(.caption.weight(.medium))
                    .foregroundStyle(stock.changePercent >= 0 ? .green : .red)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview("Positive") {
    List {
        StockRowView(stock: .apple)
    }
}

#Preview("Negative") {
    List {
        StockRowView(stock: .tesla)
    }
}
