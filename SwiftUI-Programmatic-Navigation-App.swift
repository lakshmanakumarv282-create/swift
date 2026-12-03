import SwiftUI

enum GearDestination: Hashable {
    case inventory
    case details(String)
}

struct GearNavigationScreen: View {
    @State private var path: [GearDestination] = []

    var body: some View {
        NavigationStack(path: $path) {
            Button("Open Inventory") {
                path.append(.inventory)
            }
            .navigationTitle("Dashboard")
            .navigationDestination(for: GearDestination.self) { destination in
                switch destination {
                case .inventory:
                    Button("View Tripod") {
                        path.append(.details("Tripod"))
                    }
                    .navigationTitle("Inventory")
                case .details(let name):
                    VStack(spacing: 20) {
                        Text(name)
                            .font(.title)
                        Button("Back to Dashboard") {
                            path.removeAll()
                        }
                    }
                    .navigationTitle("Details")
                }
            }
        }
    }
}

@main
struct ProgrammaticGearNavigationApp: App {
    var body: some Scene {
        WindowGroup {
            GearNavigationScreen()
        }
    }
}
