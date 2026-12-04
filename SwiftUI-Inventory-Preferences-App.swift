import SwiftUI

struct InventoryPreferencesScreen: View {
    @AppStorage("practiceGearCurrency") private var currency = "INR"
    @AppStorage("practiceGearCompactRows") private var compactRows = false

    var body: some View {
        Form {
            Picker("Currency", selection: $currency) {
                Text("INR").tag("INR")
                Text("USD").tag("USD")
                Text("EUR").tag("EUR")
            }
            Toggle("Compact rows", isOn: $compactRows)
            Text("Camera price: " + currency + " 500")
                .font(compactRows ? .caption : .headline)
            Button("Reset preferences") {
                currency = "INR"
                compactRows = false
            }
        }
    }
}

@main
struct InventoryPreferencesApp: App {
    var body: some Scene {
        WindowGroup {
            InventoryPreferencesScreen()
        }
    }
}
