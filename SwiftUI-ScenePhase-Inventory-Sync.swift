import SwiftUI

struct InventorySyncScreen: View {
    @Environment(\.scenePhase) private var scenePhase
    @State private var lastSyncDate: Date?
    @State private var syncCount = 0
    @State private var status = "Waiting for app activity"

    var body: some View {
        VStack(spacing: 16) {
            Text("Inventory Synchronization")
                .font(.title2)

            Text(status)
                .accessibilityIdentifier("syncStatus")

            Text("Completed syncs: \(syncCount)")

            if let lastSyncDate {
                Text(lastSyncDate.formatted(date: .abbreviated, time: .standard))
            }
        }
        .padding()
        .onChange(of: scenePhase) { _, newPhase in
            switch newPhase {
            case .active:
                synchronizeInventory()
            case .inactive:
                status = "App is inactive"
            case .background:
                status = "App moved to background"
            @unknown default:
                status = "Unknown app state"
            }
        }
    }

    private func synchronizeInventory() {
        syncCount += 1
        lastSyncDate = .now
        status = "Inventory synchronized"
    }
}

@main
struct ScenePhaseInventorySyncApp: App {
    var body: some Scene {
        WindowGroup {
            InventorySyncScreen()
        }
    }
}
