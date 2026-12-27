import BackgroundTasks
import Foundation

final class GearRefreshScheduler {
    static let identifier = "com.practice.photography.gear-refresh"

    func register() {
        BGTaskScheduler.shared.register(
            forTaskWithIdentifier: Self.identifier,
            using: nil
        ) { task in
            self.handle(task as! BGAppRefreshTask)
        }
    }

    func scheduleNextRefresh() throws {
        let request = BGAppRefreshTaskRequest(identifier: Self.identifier)
        request.earliestBeginDate = Date(timeIntervalSinceNow: 30 * 60)
        try BGTaskScheduler.shared.submit(request)
    }

    private func handle(_ task: BGAppRefreshTask) {
        let nextRefresh = BGAppRefreshTaskRequest(identifier: Self.identifier)
        nextRefresh.earliestBeginDate = Date(timeIntervalSinceNow: 30 * 60)
        do {
            try BGTaskScheduler.shared.submit(nextRefresh)
        } catch {
            task.setTaskCompleted(success: false)
            return
        }
        task.expirationHandler = {
            task.setTaskCompleted(success: false)
        }
        task.setTaskCompleted(success: true)
    }
}

let refreshScheduler = GearRefreshScheduler()
refreshScheduler.register()
