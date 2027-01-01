import Foundation
import LocalAuthentication

@MainActor
final class BiometricGate {
    func authenticate(reason: String) async throws -> Bool {
        let context = LAContext()
        var error: NSError?
        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) else {
            throw error ?? LAError(.biometryNotAvailable)
        }
        return try await context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason)
    }
}

@MainActor
func runBiometricGate() async {
    do {
        let accepted = try await BiometricGate().authenticate(reason: "Unlock the gear inventory")
        print(accepted ? "Access granted" : "Access denied")
    } catch {
        print(error.localizedDescription)
    }
}

Task {
    await runBiometricGate()
}
