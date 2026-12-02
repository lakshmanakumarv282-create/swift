import SwiftUI

struct DeleteGearScreen: View {
    @State private var showAlert = false
    @State private var isDeleted = false

    var body: some View {
        VStack(spacing: 20) {
            if isDeleted {
                Text("Camera deleted")
                    .foregroundStyle(.green)
                Button("Restore") {
                    isDeleted = false
                }
            } else {
                Image(systemName: "camera.fill")
                    .font(.largeTitle)
                Text("Canon Camera")
                Button("Delete Camera", role: .destructive) {
                    showAlert = true
                }
            }
        }
        .padding()
        .alert("Delete camera?", isPresented: $showAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                isDeleted = true
            }
        } message: {
            Text("Are you sure you want to delete this camera?")
        }
    }
}

@main
struct DeleteConfirmationApp: App {
    var body: some Scene {
        WindowGroup {
            DeleteGearScreen()
        }
    }
}
