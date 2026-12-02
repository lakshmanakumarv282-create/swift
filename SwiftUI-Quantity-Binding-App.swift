import SwiftUI

struct QuantityControl: View {
    @Binding var quantity: Int

    var body: some View {
        HStack {
            Button("Remove") {
                quantity -= 1
            }
            .disabled(quantity == 0)
            Text("\(quantity)")
            Button("Add") {
                quantity += 1
            }
        }
        .buttonStyle(.bordered)
    }
}

struct QuantityScreen: View {
    @State private var quantity = 1

    var body: some View {
        VStack(spacing: 20) {
            Text("Lens Inventory")
                .font(.title)
            QuantityControl(quantity: $quantity)
        }
        .padding()
    }
}

@main
struct QuantityBindingApp: App {
    var body: some Scene {
        WindowGroup {
            QuantityScreen()
        }
    }
}
