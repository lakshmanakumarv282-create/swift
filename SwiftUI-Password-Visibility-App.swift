import SwiftUI

struct PasswordVisibilityScreen: View {
    @State private var password = ""
    @State private var confirmation = ""
    @State private var visible = false

    private var valid: Bool {
        password.count >= 8 && password == confirmation
    }

    var body: some View {
        Form {
            if visible {
                TextField("Practice password", text: $password)
            } else {
                SecureField("Practice password", text: $password)
            }
            Toggle("Show password", isOn: $visible)
            SecureField("Confirm password", text: $confirmation)
            Label(password.count >= 8 ? "Length requirement met" : "Use at least 8 characters", systemImage: password.count >= 8 ? "checkmark.circle" : "circle")
            Label(valid ? "Practice validation passed" : "Enter matching passwords", systemImage: valid ? "checkmark.circle" : "circle")
            Button("Clear") {
                password = ""
                confirmation = ""
                visible = false
            }
        }
    }
}

@main
struct PasswordVisibilityApp: App {
    var body: some Scene {
        WindowGroup {
            PasswordVisibilityScreen()
        }
    }
}
