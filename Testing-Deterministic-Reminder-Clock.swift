import Foundation

protocol DateSource {
    var now: Date { get }
}

struct SystemDateSource: DateSource {
    var now: Date { Date() }
}

struct FixedDateSource: DateSource {
    let now: Date
}

struct ReminderScheduler {
    let dateSource: DateSource

    func isDue(at scheduledDate: Date) -> Bool {
        scheduledDate <= dateSource.now
    }

    func nextDate(after interval: TimeInterval) -> Date {
        dateSource.now.addingTimeInterval(interval)
    }
}

@main
struct ReminderClockExample {
    static func main() {
        let referenceDate = Date(timeIntervalSince1970: 1_800_000_000)
        let clock = FixedDateSource(now: referenceDate)
        let scheduler = ReminderScheduler(dateSource: clock)
        let dueDate = referenceDate.addingTimeInterval(-60)
        let futureDate = scheduler.nextDate(after: 3600)

        assert(scheduler.isDue(at: dueDate))
        assert(!scheduler.isDue(at: futureDate))
        assert(futureDate.timeIntervalSince(referenceDate) == 3600)
        print("Deterministic reminder checks passed")
    }
}
