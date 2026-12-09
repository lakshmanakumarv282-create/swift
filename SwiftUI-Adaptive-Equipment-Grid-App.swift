import SwiftUI

struct AdaptiveEquipmentGridScreen: View {
    let equipment = ["Camera", "Lens", "Tripod", "Flash", "Battery", "Filter"]
    @State private var selected: Set<String> = []
    let columns = [GridItem(.adaptive(minimum: 120), spacing: 12)]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(equipment, id: \.self) { item in
                    Button {
                        if selected.contains(item) {
                            selected.remove(item)
                        } else {
                            selected.insert(item)
                        }
                    } label: {
                        VStack(spacing: 12) {
                            Image(systemName: selected.contains(item) ? "checkmark.circle.fill" : "shippingbox")
                                .font(.title)
                            Text(item)
                        }
                        .frame(maxWidth: .infinity, minHeight: 100)
                        .background(Color.blue.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
            Text("\(selected.count) selected")
        }
    }
}

@main
struct AdaptiveEquipmentGridApp: App {
    var body: some Scene {
        WindowGroup { AdaptiveEquipmentGridScreen() }
    }
}
