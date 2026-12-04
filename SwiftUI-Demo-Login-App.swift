import SwiftUI

struct DemoLoginScreen: View {
    @State private var username = ""
    @State private var password = ""
    @State private var signedIn = false
    @State private var message = ""

    var body: some View {
        Form {
            if signedIn {
                Text("Welcome to your gear inventory")
                Button("Sign out") {
                    signedIn = false
                    message = ""
                }
            } else {
                Text("Practice login: demo / camera123")
                TextField("Username", text: $username)
                    .autocorrectionDisabled()
                SecureField("Password", text: $password)
                Button("Sign in") {
                    signedIn = username == "demo" && password == "camera123"
                    message = signedIn ? "" : "Invalid demo credentials"
                    password = ""
                }
                .disabled(username.isEmpty || password.isEmpty)
                Text(message)
                    .foregroundStyle(.red)
            }
        }
    }
}

@main
struct DemoLoginApp: App {
    var body: some Scene {
        WindowGroup {
            DemoLoginScreen()
        }
    }
}
