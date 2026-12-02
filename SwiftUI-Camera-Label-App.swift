import SwiftUI

@main
struct CameraLabelApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 16) {
                Image(systemName: "camera.fill")
                    .font(.system(size: 48))
                Text("My Camera")
                    .font(.title.bold())
                Text("Canon EOS")
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    }
}
