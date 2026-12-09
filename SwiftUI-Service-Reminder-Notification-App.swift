import SwiftUI
import UserNotifications

struct ServiceReminderScreen: View {
    @State private var message = ""

    var body: some View {
        VStack(spacing: 20) {
            Button("Schedule service reminder") {
                Task {
                    do {
                        let center = UNUserNotificationCenter.current()
                        guard try await center.requestAuthorization(options: [.alert, .sound]) else {
                            message = "Permission denied"
                            return
                        }
                        let content = UNMutableNotificationContent()
                        content.title = "Camera service"
                        content.body = "Check your camera and lenses"
                        content.sound = .default
                        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 60, repeats: false)
                        try await center.add(UNNotificationRequest(identifier: "service", content: content, trigger: trigger))
                        message = "Reminder scheduled for one minute from now"
                    } catch {
                        message = error.localizedDescription
                    }
                }
            }
            Button("Cancel reminder") {
                UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["service"])
                message = "Reminder cancelled"
            }
            Text(message)
        }
        .padding()
    }
}

@main
struct ServiceReminderApp: App {
    var body: some Scene {
        WindowGroup { ServiceReminderScreen() }
    }
}
