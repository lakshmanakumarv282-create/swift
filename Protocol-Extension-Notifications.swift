protocol Notifiable {
    var recipient: String { get }
    func send(_ message: String)
}

extension Notifiable {
    func send(_ message: String) {
        print("To \(recipient): \(message)")
    }
}

struct EmailNotification: Notifiable {
    let recipient: String
}

struct AppNotification: Notifiable {
    let recipient: String
    func send(_ message: String) {
        print("App alert for \(recipient): \(message)")
    }
}

let notifications: [any Notifiable] = [EmailNotification(recipient: "Alex"), AppNotification(recipient: "Sam")]
for notification in notifications {
    notification.send("Inventory updated")
}
