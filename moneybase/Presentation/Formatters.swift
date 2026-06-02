import Foundation

extension FormatStyle where Self == ChangePercentFormatStyle {
    static var changePercent: ChangePercentFormatStyle { .init() }
}

struct ChangePercentFormatStyle: FormatStyle {
    func format(_ value: Double) -> String {
        let sign = value >= 0 ? "+" : ""
        return "\(sign)\(String(format: "%.2f", value))%"
    }
}
