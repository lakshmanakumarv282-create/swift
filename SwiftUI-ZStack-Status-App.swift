import SwiftUI

@main
struct GearStatusApp: App {
    var body: some Scene {
        WindowGroup {
            ZStack(alignment: .topTrailing) {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.blue.opacity(0.15))
                Image(systemName: "camera.fill")
                    .font(.system(size: 60))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                Text("Available")
                    .font(.caption.bold())
                    .padding(8)
                    .background(Color.green.opacity(0.3))
                    .clipShape(Capsule())
                    .padding(12)
            }
            .frame(width: 260, height: 180)
        }
    }
}
