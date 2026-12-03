import SwiftUI

@main
struct InventoryTabsApp: App {
    @State private var selectedTab = 0

    var body: some Scene {
        WindowGroup {
            TabView(selection: $selectedTab) {
                VStack(spacing: 16) {
                    Text("Dashboard")
                        .font(.title)
                    Button("Open Inventory") {
                        selectedTab = 1
                    }
                }
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)

                Text("My Photography Gear")
                    .tabItem {
                        Label("Gear", systemImage: "camera")
                    }
                    .tag(1)

                Text("Profile Settings")
                    .tabItem {
                        Label("Profile", systemImage: "person")
                    }
                    .tag(2)
            }
        }
    }
}
