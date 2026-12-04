import SwiftUI
import LocalAuthentication

struct BiometricUnlockScreen: View {
    @State private var unlocked = false
    @State private var message = ""
    @State private var busy = false

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: unlocked ? "lock.open" : "lock")
                .font(.largeTitle)
            Text(unlocked ? "Inventory unlocked" : "Inventory locked")
            Button(unlocked ? "Lock" : "Unlock with biometrics") {
                if unlocked {
                    unlocked = false
                    message = ""
                } else {
                    Task { await authenticate() }
                }
            }
            .disabled(busy)
            Text(message)
        }
        .padding()
    }

    @MainActor
    private func authenticate() async {
        busy = true
        defer { busy = false }
        let context = LAContext()
        var error: NSError?
        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) else {
            message = error?.localizedDescription ?? "Biometrics unavailable"
            return
        }
        do {
            unlocked = try await context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: "Unlock your gear inventory")
            message = unlocked ? "" : "Authentication failed"
        } catch {
            message = error.localizedDescription
        }
    }
}

@main
struct BiometricUnlockApp: App {
    var body: some Scene {
        WindowGroup {
            BiometricUnlockScreen()
        }
    }
}
