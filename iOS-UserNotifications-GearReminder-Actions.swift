import UserNotifications

final class GearReminderCoordinator: NSObject, UNUserNotificationCenterDelegate {
    static let shared = GearReminderCoordinator()

    private let center = UNUserNotificationCenter.current()
    private let categoryIdentifier = "GEAR_MAINTENANCE"

    func configure() {
        let completeAction = UNNotificationAction(
            identifier: "MARK_COMPLETE",
            title: "Mark Complete",
            options: [.authenticationRequired]
        )
        let remindLaterAction = UNNotificationAction(
            identifier: "REMIND_LATER",
            title: "Remind Me Later"
        )
        let category = UNNotificationCategory(
            identifier: categoryIdentifier,
            actions: [completeAction, remindLaterAction],
            intentIdentifiers: [],
            options: []
        )
        center.setNotificationCategories([category])
        center.delegate = self
    }

    func requestPermission() async throws -> Bool {
        try await center.requestAuthorization(options: [.alert, .sound, .badge])
    }

    func scheduleReminder(identifier: String, gearName: String, date: Date) async throws {
        let content = UNMutableNotificationContent()
        content.title = "Gear Maintenance"
        content.body = "Maintenance is due for \(gearName)."
        content.sound = .default
        content.categoryIdentifier = categoryIdentifier

        let components = Calendar.current.dateComponents(
            [.year, .month, .day, .hour, .minute],
            from: date
        )
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
        let request = UNNotificationRequest(
            identifier: identifier,
            content: content,
            trigger: trigger
        )
        try await center.add(request)
    }

    func cancelReminder(identifier: String) {
        center.removePendingNotificationRequests(withIdentifiers: [identifier])
    }

    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {
        switch response.actionIdentifier {
        case "MARK_COMPLETE":
            NotificationCenter.default.post(name: .gearMaintenanceCompleted, object: response.notification.request.identifier)
        case "REMIND_LATER":
            NotificationCenter.default.post(name: .gearMaintenanceDeferred, object: response.notification.request.identifier)
        default:
            break
        }
        completionHandler()
    }
}

extension Notification.Name {
    static let gearMaintenanceCompleted = Notification.Name("gearMaintenanceCompleted")
    static let gearMaintenanceDeferred = Notification.Name("gearMaintenanceDeferred")
}
