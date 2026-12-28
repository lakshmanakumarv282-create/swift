import SwiftData
import Foundation

@Model
final class MaintenanceEntry {
    var title: String
    var completedAt: Date
    var cost: Double
    var notes: String

    init(title: String, completedAt: Date = .now, cost: Double, notes: String = "") {
        self.title = title
        self.completedAt = completedAt
        self.cost = cost
        self.notes = notes
    }
}

@Model
final class TrackedGear {
    @Attribute(.unique) var serialNumber: String
    var name: String
    var purchaseDate: Date
    @Relationship(deleteRule: .cascade) var maintenanceEntries: [MaintenanceEntry]

    init(
        serialNumber: String,
        name: String,
        purchaseDate: Date = .now,
        maintenanceEntries: [MaintenanceEntry] = []
    ) {
        self.serialNumber = serialNumber
        self.name = name
        self.purchaseDate = purchaseDate
        self.maintenanceEntries = maintenanceEntries
    }

    var totalMaintenanceCost: Double {
        maintenanceEntries.reduce(0) { $0 + $1.cost }
    }
}

let maintenanceEntry = MaintenanceEntry(
    title: "Sensor cleaning",
    cost: 850,
    notes: "Professional cleaning"
)

let trackedGear = TrackedGear(
    serialNumber: "CAM-2026-001",
    name: "Mirrorless Camera",
    maintenanceEntries: [maintenanceEntry]
)

let gearModelContainer = try ModelContainer(
    for: TrackedGear.self,
    MaintenanceEntry.self,
    configurations: ModelConfiguration(isStoredInMemoryOnly: true)
)

let gearModelContext = gearModelContainer.mainContext
gearModelContext.insert(trackedGear)
try gearModelContext.save()
precondition(trackedGear.totalMaintenanceCost == 850)
