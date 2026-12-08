import SwiftUI
import Charts

struct GearValue: Identifiable {
    let category: String
    let amount: Int
    var id: String { category }
}

struct GearValueChartScreen: View {
    let values = [
        GearValue(category: "Camera", amount: 45000),
        GearValue(category: "Lens", amount: 22000),
        GearValue(category: "Tripod", amount: 4000)
    ]

    var body: some View {
        VStack {
            Text("Inventory value in INR").font(.headline)
            Chart(values) { item in
                BarMark(
                    x: .value("Category", item.category),
                    y: .value("Value", item.amount)
                )
                .foregroundStyle(by: .value("Category", item.category))
            }
            .frame(height: 260)
            Text("Total: \(values.reduce(0) { $0 + $1.amount }) INR")
        }
        .padding()
    }
}

@main
struct GearValueChartApp: App {
    var body: some Scene {
        WindowGroup { GearValueChartScreen() }
    }
}
