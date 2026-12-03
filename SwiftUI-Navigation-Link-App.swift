import SwiftUI

@main
struct GearNavigationApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                VStack(spacing: 20) {
                    NavigationLink("Camera Details") {
                        VStack {
                            Image(systemName: "camera.fill")
                                .font(.largeTitle)
                            Text("Canon EOS")
                        }
                        .navigationTitle("Camera")
                    }
                    NavigationLink("Lens Details") {
                        Text("50 mm Lens")
                            .navigationTitle("Lens")
                    }
                }
                .navigationTitle("My Gear")
            }
        }
    }
}
