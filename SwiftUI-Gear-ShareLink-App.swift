import SwiftUI

struct GearShareScreen: View {
    @State private var name = "Camera"
    @State private var condition = "Good"

    var summary: String {
        "Equipment: \(name) | Condition: \(condition)"
    }

    var body: some View {
        Form {
            TextField("Equipment", text: $name)
            Picker("Condition", selection: $condition) {
                ForEach(["Good", "Fair", "Needs service"], id: \.self) { Text($0) }
            }
            ShareLink(item: summary) {
                Label("Share equipment details", systemImage: "square.and.arrow.up")
            }
            .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
    }
}

@main
struct GearShareApp: App {
    var body: some Scene {
        WindowGroup { GearShareScreen() }
    }
}
